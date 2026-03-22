import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show debugPrint;
import 'package:get/get.dart';

import '../../../core/widgets/custom_button.dart';
import '../../../core/widgets/custom_text_field.dart';
import '../../../core/widgets/loading_indicator.dart';
import '../../../routes/app_pages.dart';
import '../../cart/controllers/cart_controller.dart';
import '../controllers/checkout_controller.dart';
import '../widgets/order_summary_card.dart';
import '../widgets/payment_method_selector.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({Key? key}) : super(key: key);

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final _checkoutController = Get.find<CheckoutController>();
  final _cartController = Get.find<CartController>();
  
  // Use the controller's form key instead of creating a new one
  
  @override
  void initState() {
    super.initState();
    _cartController.fetchCart();
    
    // Ensure the form is properly initialized
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_checkoutController.shippingFormKey.currentState == null) {
        debugPrint('Warning: Form state is null in checkout screen');
      }
    });
  }

  Future<void> _placeOrder() async {
    // Use the controller's form key
    if (_checkoutController.shippingFormKey.currentState != null && _checkoutController.shippingFormKey.currentState!.validate()) {
      final result = await _checkoutController.placeOrder();
      
      if (result) {
        Get.toNamed(Routes.ORDER_DETAILS, arguments: {
          'orderId': _checkoutController.createdOrder.value!.id,
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Checkout'),
      ),
      body: Obx(() {
        if (_cartController.isLoading || _checkoutController.isLoading) {
          return const LoadingIndicator();
        }

        if (_cartController.cart.value.items.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.shopping_cart_outlined,
                  size: 100,
                  color: Colors.grey,
                ),
                const SizedBox(height: 16),
                Text(
                  'Your cart is empty',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 8),
                Text(
                  'Add items to your cart to checkout',
                  style: Theme.of(context).textTheme.bodyLarge,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: 200,
                  child: CustomButton(
                    text: 'Continue Shopping',
                    onPressed: () => Get.offAllNamed(Routes.HOME),
                    type: ButtonType.primary,
                  ),
                ),
              ],
            ),
          );
        }

        return Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildShippingAddressSection(),
                    const SizedBox(height: 24),
                    _buildPaymentMethodSection(),
                    const SizedBox(height: 24),
                    OrderSummaryCard(
                      items: _cartController.cart.value.items,
                      subtotal: _cartController.cart.value.subtotal,
                      tax: _cartController.cart.value.tax,
                      shipping: _cartController.cart.value.shipping,
                      total: _cartController.cart.value.total,
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
            _buildBottomButton(),
          ],
        );
      }),
    );
  }

  Widget _buildShippingAddressSection() {
    return Form(
      key: _checkoutController.shippingFormKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
        Text(
          'Shipping Address',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 16),
        CustomTextField(
          controller: _checkoutController.streetController,
          label: 'Street Address',
          hint: 'Enter your street address',
          prefixIcon: Icons.location_on_outlined,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter your street address';
            }
            return null;
          },
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: CustomTextField(
                controller: _checkoutController.cityController,
                label: 'City',
                hint: 'Enter your city',
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your city';
                  }
                  return null;
                },
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: CustomTextField(
                controller: _checkoutController.stateController,
                label: 'State',
                hint: 'Enter your state',
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your state';
                  }
                  return null;
                },
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: CustomTextField(
                controller: _checkoutController.zipCodeController,
                label: 'ZIP Code',
                hint: 'Enter your ZIP code',
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your ZIP code';
                  }
                  if (value.length != 6) {
                    return 'Please enter a valid 6-digit ZIP code';
                  }
                  return null;
                },
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: CustomTextField(
                controller: _checkoutController.countryController,
                label: 'Country',
                hint: 'Enter your country',
                enabled: false,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your country';
                  }
                  return null;
                },
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        CustomTextField(
          controller: _checkoutController.phoneController,
          label: 'Phone Number',
          hint: 'Enter your phone number',
          prefixIcon: Icons.phone_outlined,
          prefixText: '+91 ',
          keyboardType: TextInputType.phone,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter your phone number';
            }
            if (value.length != 10) {
              return 'Please enter a valid 10-digit phone number';
            }
            return null;
          },
        ),
      ],
    ),
    );
  }

  Widget _buildPaymentMethodSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Payment Method',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 16),
        PaymentMethodSelector(
          selectedMethod: _checkoutController.selectedPaymentMethod.value,
          onMethodSelected: (method) {
            _checkoutController.setPaymentMethod(method);
          },
        ),
      ],
    );
  }

  Widget _buildBottomButton() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: CustomButton(
        text: 'Place Order',
        onPressed: _placeOrder,
        type: ButtonType.primary,
      ),
    );
  }
}
