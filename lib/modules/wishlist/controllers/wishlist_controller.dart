import 'package:get/get.dart';

import '../../../core/utils/base_controller.dart';
import '../../../data/models/wishlist_model.dart';
import '../../../services/wishlist_service.dart';

class WishlistController extends BaseController {
  final WishlistService _wishlistService;

  final Rx<Wishlist> wishlist = Wishlist.empty().obs;

  WishlistController({required WishlistService wishlistService})
      : _wishlistService = wishlistService;

  @override
  void onInit() {
    super.onInit();
    fetchWishlist();
  }

  Future<void> fetchWishlist() async {
    startLoading();
    try {
      final response = await _wishlistService.getWishlist();
      if (response.success && response.data != null) {
        wishlist.value = response.data!;
      } else {
        setError(response.message);
      }
    } catch (e) {
      setError('Failed to fetch wishlist: $e');
    } finally {
      stopLoading();
    }
  }

  Future<bool> addToWishlist(String productId) async {
    startLoading();
    try {
      final response = await _wishlistService.addToWishlist(productId);

      if (response.success && response.data != null) {
        wishlist.value = response.data!;
        showSuccessSnackbar(message: 'Product added to wishlist');
        return true;
      } else {
        setError(response.message);
        showErrorSnackbar(message: response.message);
        return false;
      }
    } catch (e) {
      setError('Failed to add product to wishlist: $e');
      showErrorSnackbar(message: 'Failed to add product to wishlist');
      return false;
    } finally {
      stopLoading();
    }
  }

  Future<bool> toggleWishlist(String productId) async {
    startLoading();
    try {
      final response = await _wishlistService.toggleWishlist(productId);

      if (response.success && response.data != null) {
        wishlist.value = response.data!;
        
        final isAdded = isProductInWishlist(productId);
        showSuccessSnackbar(
          message: isAdded
              ? 'Product added to wishlist'
              : 'Product removed from wishlist',
        );
        return true;
      } else {
        setError(response.message);
        showErrorSnackbar(message: response.message);
        return false;
      }
    } catch (e) {
      setError('Failed to toggle wishlist: $e');
      showErrorSnackbar(message: 'Failed to update wishlist');
      return false;
    } finally {
      stopLoading();
    }
  }

  Future<bool> removeFromWishlist(String productId) async {
    startLoading();
    try {
      final response = await _wishlistService.removeFromWishlist(productId);

      if (response.success && response.data != null) {
        wishlist.value = response.data!;
        showSuccessSnackbar(message: 'Product removed from wishlist');
        return true;
      } else {
        setError(response.message);
        showErrorSnackbar(message: response.message);
        return false;
      }
    } catch (e) {
      setError('Failed to remove product from wishlist: $e');
      showErrorSnackbar(message: 'Failed to remove product from wishlist');
      return false;
    } finally {
      stopLoading();
    }
  }

  Future<bool> clearWishlist() async {
    startLoading();
    try {
      final response = await _wishlistService.clearWishlist();

      if (response.success) {
        wishlist.value = Wishlist.empty();
        showSuccessSnackbar(message: 'Wishlist cleared');
        return true;
      } else {
        setError(response.message);
        showErrorSnackbar(message: response.message);
        return false;
      }
    } catch (e) {
      setError('Failed to clear wishlist: $e');
      showErrorSnackbar(message: 'Failed to clear wishlist');
      return false;
    } finally {
      stopLoading();
    }
  }

  int get wishlistItemCount => wishlist.value.items.length;

  bool isProductInWishlist(String productId) {
    return wishlist.value.items.any((item) => item.product.id == productId);
  }
}
