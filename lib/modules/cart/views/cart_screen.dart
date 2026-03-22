import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/widgets/custom_button.dart';
import '../../../core/widgets/loading_indicator.dart';
import '../../../routes/app_pages.dart';
import '../controllers/cart_controller.dart';
import '../widgets/cart_item_card.dart';
import '../widgets/price_summary_card.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({Key? key}) : super(key: key);

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final _cartController = Get.find<CartController>();

  @override
  void initState() {
    super.initState();
    // Fetch cart data when screen is opened
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _cartController.fetchCart();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Cart'),
        actions: [
          TextButton.icon(
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text('Clear Cart'),
                  content: const Text('Are you sure you want to clear your cart?'),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Cancel'),
                    ),
                    TextButton(
                      onPressed: () async {
                        Navigator.pop(context);
                        await _cartController.clearCart();
                        setState(() {}); // Force rebuild after clearing cart
                      },
                      child: const Text('Clear'),
                    ),
                  ],
                ),
              );
            },
            icon: const Icon(Icons.delete_outline, color: Colors.white),
            label: const Text('Clear', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
      body: Obx(() {
        if (_cartController.isLoading) {
          return const LoadingIndicator();
        }

        if (_cartController.cart.value.items.isEmpty) {
          return _buildEmptyCart();
        }

        return Column(
          children: [
            Expanded(
              child: RefreshIndicator(
                onRefresh: () => _cartController.fetchCart(),
                child: ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: _cartController.cart.value.items.length,
                  itemBuilder: (context, index) {
                    final item = _cartController.cart.value.items[index];
                    return CartItemCard(
                      item: item,
                      onRemove: () => _cartController.removeFromCart(item.id),
                      onQuantityChanged: (quantity) {
                        _cartController.updateCartItem(
                          itemId: item.id,
                          quantity: quantity,
                        );
                      },
                    );
                  },
                ),
              ),
            ),
            PriceSummaryCard(
              subtotal: _cartController.cart.value.subtotal,
              tax: _cartController.cart.value.tax,
              shipping: _cartController.cart.value.shipping,
              total: _cartController.cart.value.total,
              onCheckout: () => Get.toNamed(Routes.CHECKOUT),
            ),
          ],
        );
      }),
    );
  }

  Widget _buildEmptyCart() {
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
            'Add items to your cart to continue shopping',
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
}
