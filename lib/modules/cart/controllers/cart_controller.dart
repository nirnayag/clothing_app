import 'package:flutter/foundation.dart' show debugPrint;
import 'package:get/get.dart';

import '../../../core/utils/base_controller.dart';
import '../../../data/models/cart_model.dart';
import '../../../data/models/product_model.dart';
import '../../../services/cart_service.dart';

class CartController extends BaseController {
  final CartService _cartService;

  final Rx<Cart> cart = Cart.empty().obs;

  CartController({required CartService cartService}) : _cartService = cartService;

  @override
  void onInit() {
    super.onInit();
    fetchCart();
  }

  Future<void> fetchCart() async {
    startLoading();
    try {
      debugPrint('Fetching cart...');
      final response = await _cartService.getCart();
      if (response.success && response.data != null) {
        cart.value = response.data!;
        debugPrint('Cart fetched successfully: ${cart.value.items.length} items');
      } else {
        setError(response.message);
        debugPrint('Error fetching cart: ${response.message}');
      }
    } catch (e) {
      setError('Failed to fetch cart: $e');
      debugPrint('Exception fetching cart: $e');
    } finally {
      stopLoading();
      // Force UI update
      cart.refresh();
    }
  }

  Future<bool> addToCart({
    required Product product,
    required int quantity,
    required String size,
    required String color,
  }) async {
    startLoading();
    try {
      final response = await _cartService.addToCart(
        productId: product.id,
        quantity: quantity,
        size: size,
        color: color,
      );

      if (response.success && response.data != null) {
        cart.value = response.data!;
        // Force UI update
        cart.refresh();
        debugPrint('Product added to cart successfully: ${cart.value.items.length} items');
        showSuccessSnackbar(message: 'Product added to cart');
        return true;
      } else {
        setError(response.message);
        showErrorSnackbar(message: response.message);
        return false;
      }
    } catch (e) {
      setError('Failed to add product to cart: $e');
      showErrorSnackbar(message: 'Failed to add product to cart');
      return false;
    } finally {
      stopLoading();
    }
  }

  Future<bool> updateCartItem({
    required String itemId,
    required int quantity,
  }) async {
    startLoading();
    try {
      final response = await _cartService.updateCartItem(
        itemId: itemId,
        quantity: quantity,
      );

      if (response.success && response.data != null) {
        cart.value = response.data!;
        // Force UI update
        cart.refresh();
        debugPrint('Cart item updated successfully');
        return true;
      } else {
        setError(response.message);
        showErrorSnackbar(message: response.message);
        return false;
      }
    } catch (e) {
      setError('Failed to update cart item: $e');
      showErrorSnackbar(message: 'Failed to update cart item');
      return false;
    } finally {
      stopLoading();
    }
  }

  Future<bool> removeFromCart(String itemId) async {
    startLoading();
    try {
      final response = await _cartService.removeFromCart(itemId);

      if (response.success && response.data != null) {
        cart.value = response.data!;
        // Force UI update
        cart.refresh();
        debugPrint('Item removed from cart successfully');
        showSuccessSnackbar(message: 'Item removed from cart');
        return true;
      } else {
        setError(response.message);
        showErrorSnackbar(message: response.message);
        return false;
      }
    } catch (e) {
      setError('Failed to remove item from cart: $e');
      showErrorSnackbar(message: 'Failed to remove item from cart');
      return false;
    } finally {
      stopLoading();
    }
  }

  Future<bool> clearCart() async {
    startLoading();
    try {
      final response = await _cartService.clearCart();

      if (response.success) {
        cart.value = Cart.empty();
        // Force UI update
        cart.refresh();
        debugPrint('Cart cleared successfully');
        showSuccessSnackbar(message: 'Cart cleared');
        return true;
      } else {
        setError(response.message);
        showErrorSnackbar(message: response.message);
        return false;
      }
    } catch (e) {
      setError('Failed to clear cart: $e');
      showErrorSnackbar(message: 'Failed to clear cart');
      return false;
    } finally {
      stopLoading();
    }
  }

  int get cartItemCount => cart.value.items.length;

  double get cartTotal => cart.value.total;

  bool isProductInCart(String productId) {
    return cart.value.items.any((item) => item.product.id == productId);
  }

  CartItem? getCartItem(String productId) {
    try {
      return cart.value.items.firstWhere((item) => item.product.id == productId);
    } catch (e) {
      return null;
    }
  }
}
