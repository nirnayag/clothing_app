import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/widgets/custom_button.dart';
import '../../../core/widgets/loading_indicator.dart';
import '../../../routes/app_pages.dart';
import '../../cart/controllers/cart_controller.dart';
import '../controllers/wishlist_controller.dart';
import '../widgets/wishlist_item_card.dart';

class WishlistScreen extends StatefulWidget {
  const WishlistScreen({Key? key}) : super(key: key);

  @override
  State<WishlistScreen> createState() => _WishlistScreenState();
}

class _WishlistScreenState extends State<WishlistScreen> {
  final _wishlistController = Get.find<WishlistController>();
  final _cartController = Get.find<CartController>();

  @override
  void initState() {
    super.initState();
    _wishlistController.fetchWishlist();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Wishlist'),
        actions: [
          TextButton.icon(
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text('Clear Wishlist'),
                  content: const Text('Are you sure you want to clear your wishlist?'),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Cancel'),
                    ),
                    TextButton(
                      onPressed: () {
                        _wishlistController.clearWishlist();
                        Navigator.pop(context);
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
        if (_wishlistController.isLoading) {
          return const LoadingIndicator();
        }

        if (_wishlistController.wishlist.value.items.isEmpty) {
          return _buildEmptyWishlist();
        }

        return RefreshIndicator(
          onRefresh: () => _wishlistController.fetchWishlist(),
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: _wishlistController.wishlist.value.items.length,
            itemBuilder: (context, index) {
              final item = _wishlistController.wishlist.value.items[index];
              return WishlistItemCard(
                item: item,
                onRemove: () => _wishlistController.removeFromWishlist(item.product.id),
                onAddToCart: () {
                  // Default to first size and color if available
                  final size = item.product.sizes.isNotEmpty ? item.product.sizes.first : '';
                  final color = item.product.colors.isNotEmpty ? item.product.colors.first : '';
                  
                  if (size.isEmpty || color.isEmpty) {
                    // If size or color is not available, navigate to product details
                    Get.toNamed(
                      Routes.PRODUCT_DETAILS,
                      arguments: {'productId': item.product.id},
                    );
                  } else {
                    _cartController.addToCart(
                      product: item.product,
                      quantity: 1,
                      size: size,
                      color: color,
                    );
                  }
                },
                onTap: () => Get.toNamed(
                  Routes.PRODUCT_DETAILS,
                  arguments: {'productId': item.product.id},
                ),
              );
            },
          ),
        );
      }),
    );
  }

  Widget _buildEmptyWishlist() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.favorite_border,
            size: 100,
            color: Colors.grey,
          ),
          const SizedBox(height: 16),
          Text(
            'Your wishlist is empty',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 8),
          Text(
            'Add items to your wishlist to save them for later',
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
