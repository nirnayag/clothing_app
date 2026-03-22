import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';

class RazorpayService extends GetxService {
  late Razorpay _razorpay;
  
  // Razorpay credentials
  final String keyId = 'rzp_test_RdgyZIdaSeJFJT';
  final String keySecret = 'WYRMH2zP8KgkqDjSQaleGta4';
  
  // Payment status
  final RxBool isPaymentSuccess = false.obs;
  final RxBool isPaymentError = false.obs;
  final RxString paymentErrorMessage = ''.obs;
  final RxString paymentId = ''.obs;
  
  @override
  void onInit() {
    super.onInit();
    _initRazorpay();
  }
  
  @override
  void onClose() {
    _razorpay.clear();
    super.onClose();
  }
  
  void _initRazorpay() {
    debugPrint('Initializing Razorpay...');
    try {
      _razorpay = Razorpay();
      _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccess);
      _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentError);
      _razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _handleExternalWallet);
      debugPrint('Razorpay initialized successfully');
    } catch (e) {
      debugPrint('Error initializing Razorpay: $e');
    }
  }
  
  void _handlePaymentSuccess(PaymentSuccessResponse response) {
    debugPrint('Payment success: ${response.paymentId}');
    isPaymentSuccess.value = true;
    isPaymentError.value = false;
    paymentId.value = response.paymentId ?? '';
  }
  
  void _handlePaymentError(PaymentFailureResponse response) {
    debugPrint('Payment error: ${response.message}');
    isPaymentSuccess.value = false;
    isPaymentError.value = true;
    paymentErrorMessage.value = response.message ?? 'Payment failed';
  }
  
  void _handleExternalWallet(ExternalWalletResponse response) {
    debugPrint('External wallet: ${response.walletName}');
  }
  
  void resetPaymentStatus() {
    isPaymentSuccess.value = false;
    isPaymentError.value = false;
    paymentErrorMessage.value = '';
    paymentId.value = '';
  }
  
  Future<void> startPayment({
    required String orderId,
    required double amount,
    required String name,
    required String description,
    required String email,
    required String contact,
  }) async {
    try {
      // Reset payment status
      resetPaymentStatus();
      
      // Convert amount to paise (Razorpay expects amount in smallest currency unit)
      final amountInPaise = (amount * 100).toInt();
      
      debugPrint('Starting Razorpay payment with amount: $amount ($amountInPaise paise)');
      debugPrint('Order ID: $orderId');
      
      var options = {
        'key': keyId,
        'amount': amountInPaise,
        'name': name,
        'description': description,
        // Don't use order_id unless it's a server-generated Razorpay order ID
        // 'order_id': orderId,
        'prefill': {
          'contact': contact,
          'email': email,
        },
        'theme': {
          'color': '#3f51b5',
        },
        // Add notes for reference
        'notes': {
          'order_id': orderId,
          'merchant_order_id': orderId,
        }
      };
      
      debugPrint('Opening Razorpay with options: $options');
      _razorpay.open(options);
    } catch (e) {
      debugPrint('Error: $e');
      isPaymentError.value = true;
      paymentErrorMessage.value = 'Error starting payment: $e';
    }
  }
}
