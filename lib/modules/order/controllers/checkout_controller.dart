import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/utils/base_controller.dart';
import '../../../data/models/order_model.dart';
import '../../../data/models/payment_model.dart';
import '../../../data/models/user_model.dart';
import '../../../modules/cart/controllers/cart_controller.dart';
import '../../../services/order_service.dart';
import '../../../services/payment_service.dart';
import '../../../services/razorpay_service.dart';

class CheckoutController extends BaseController {
  final OrderService _orderService;
  final PaymentService _paymentService;
  final CartController _cartController;
  final RazorpayService _razorpayService;

  final GlobalKey<FormState> shippingFormKey = GlobalKey<FormState>();
  final TextEditingController streetController = TextEditingController();
  final TextEditingController cityController = TextEditingController();
  final TextEditingController stateController = TextEditingController();
  final TextEditingController countryController = TextEditingController();
  final TextEditingController zipCodeController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();

  final RxString selectedPaymentMethod = 'card'.obs;
  final Rx<Order?> createdOrder = Rx<Order?>(null);
  final Rx<Payment?> payment = Rx<Payment?>(null);
  final RxString rawOrderId = ''.obs; // Store the raw order ID from the response

  CheckoutController({
    required OrderService orderService,
    required PaymentService paymentService,
    required CartController cartController,
    required RazorpayService razorpayService,
  })  : _orderService = orderService,
        _paymentService = paymentService,
        _cartController = cartController,
        _razorpayService = razorpayService;

  @override
  void onInit() {
    super.onInit();
    countryController.text = 'India'; // Default country
  }

  @override
  void onClose() {
    streetController.dispose();
    cityController.dispose();
    stateController.dispose();
    countryController.dispose();
    zipCodeController.dispose();
    phoneController.dispose();
    super.onClose();
  }

  void setPaymentMethod(String method) {
    selectedPaymentMethod.value = method;
  }

  Future<bool> placeOrder() async {
    // Check if the form is valid and handle null case
    if (shippingFormKey.currentState == null || !shippingFormKey.currentState!.validate()) {
      showErrorSnackbar(message: 'Please fill all required fields');
      return false;
    }

    startLoading();
    try {
      final shippingAddress = Address(
        street: streetController.text,
        city: cityController.text,
        state: stateController.text,
        country: countryController.text,
        zipCode: zipCodeController.text,
        phone: phoneController.text,
      );

      final response = await _orderService.createOrder(
        shippingAddress: shippingAddress,
        paymentMethod: selectedPaymentMethod.value,
      );

      if (response.success && response.data != null) {
        createdOrder.value = response.data;
        
        // Store the raw order ID for payment creation
        rawOrderId.value = response.data!.id;
        
        // If the ID is empty, try to extract it from the response data
        if (rawOrderId.value.isEmpty && response.data!.toJson().containsKey('_id')) {
          rawOrderId.value = response.data!.toJson()['_id'] ?? '';
          debugPrint('Extracted raw order ID from _id: ${rawOrderId.value}');
        }
        
        // Debug log to check the order response
        debugPrint('Order created successfully with ID: $rawOrderId');
        debugPrint('Order response: ${response.data!.toJson()}');
        
        // For COD, just complete the order
        if (selectedPaymentMethod.value == 'cod') {
          showSuccessSnackbar(message: 'Order placed successfully');
          // Clear cart after successful order
          await _cartController.clearCart();
          return true;
        } 
        // For card or UPI, initiate payment
        else {
          // Create payment first
          final paymentResult = await createPayment();
          if (paymentResult) {
            // Start Razorpay payment flow
            await initiateRazorpayPayment();
            
            // Check payment status after Razorpay flow
            if (_razorpayService.isPaymentSuccess.value) {
              // Verify payment with backend
              final verifyResult = await verifyPayment(
                paymentId: _razorpayService.paymentId.value,
                signature: 'signature', // This would come from Razorpay in a real implementation
              );
              
              if (verifyResult) {
                showSuccessSnackbar(message: 'Payment successful');
                // Clear cart after successful payment
                await _cartController.clearCart();
                return true;
              } else {
                return false;
              }
            } else if (_razorpayService.isPaymentError.value) {
              setError(_razorpayService.paymentErrorMessage.value);
              showErrorSnackbar(message: _razorpayService.paymentErrorMessage.value);
              return false;
            } else {
              // Payment was canceled
              setError('Payment was canceled');
              showErrorSnackbar(message: 'Payment was canceled');
              return false;
            }
          } else {
            return false;
          }
        }
      } else {
        setError(response.message);
        showErrorSnackbar(message: response.message);
        return false;
      }
    } catch (e) {
      setError('Failed to place order: $e');
      showErrorSnackbar(message: 'Failed to place order');
      return false;
    } finally {
      stopLoading();
    }
  }

  Future<bool> createPayment() async {
    if (createdOrder.value == null) {
      showErrorSnackbar(message: 'Order not created');
      return false;
    }

    startLoading();
    try {
      // Debug log to check the order ID
      debugPrint('Creating payment for order ID: ${rawOrderId.value}');
      
      final response = await _paymentService.createPayment(
        orderId: rawOrderId.value,
        amount: createdOrder.value!.total,
      );

      if (response.success && response.data != null) {
        payment.value = response.data;
        return true;
      } else {
        setError(response.message);
        showErrorSnackbar(message: response.message);
        return false;
      }
    } catch (e) {
      setError('Failed to create payment: $e');
      showErrorSnackbar(message: 'Failed to create payment');
      return false;
    } finally {
      stopLoading();
    }
  }

  Future<bool> verifyPayment({
    required String paymentId,
    required String signature,
  }) async {
    if (createdOrder.value == null) {
      showErrorSnackbar(message: 'Order not created');
      return false;
    }

    startLoading();
    try {
      // Debug log to check the order ID
      debugPrint('Verifying payment for order ID: ${rawOrderId.value}');
      
      final response = await _paymentService.verifyPayment(
        orderId: rawOrderId.value,
        paymentId: paymentId,
        signature: signature,
      );

      if (response.success && response.data != null) {
        payment.value = response.data;
        showSuccessSnackbar(message: 'Payment successful');
        return true;
      } else {
        setError(response.message);
        showErrorSnackbar(message: response.message);
        return false;
      }
    } catch (e) {
      setError('Failed to verify payment: $e');
      showErrorSnackbar(message: 'Failed to verify payment');
      return false;
    } finally {
      stopLoading();
    }
  }
  
  Future<void> initiateRazorpayPayment() async {
    if (createdOrder.value == null) {
      showErrorSnackbar(message: 'Order not created');
      return;
    }
    
    // Reset Razorpay payment status
    _razorpayService.resetPaymentStatus();
    
    // Debug log to check the order ID
    debugPrint('Initiating Razorpay payment for order ID: ${rawOrderId.value}');
    
    // Start Razorpay payment
    await _razorpayService.startPayment(
      orderId: rawOrderId.value,
      amount: createdOrder.value!.total,
      name: 'TechExpreso Clothing',
      description: 'Order #${createdOrder.value!.orderNumber}',
      email: 'customer@example.com', // This should come from user profile
      contact: phoneController.text,
    );
  }
}
