import 'package:get/get.dart';

import '../core/constants/app_constants.dart';
import '../data/models/api_response.dart';
import '../data/models/wishlist_model.dart';
import 'api_service_interface.dart';

class WishlistService extends GetxService {
  final ApiServiceInterface _apiService;

  WishlistService({required ApiServiceInterface apiService}) : _apiService = apiService;

  Future<ApiResponse<Wishlist>> getWishlist() async {
    return await _apiService.get<Wishlist>(
      AppConstants.wishlist,
      requiresAuth: true,
      fromJson: (data) => Wishlist.fromJson(data),
    );
  }

  Future<ApiResponse<Wishlist>> addToWishlist(String productId) async {
    return await _apiService.post<Wishlist>(
      AppConstants.addToWishlist,
      body: {'productId': productId},
      requiresAuth: true,
      fromJson: (data) => Wishlist.fromJson(data),
    );
  }

  Future<ApiResponse<Wishlist>> toggleWishlist(String productId) async {
    return await _apiService.post<Wishlist>(
      AppConstants.toggleWishlist,
      body: {'productId': productId},
      requiresAuth: true,
      fromJson: (data) => Wishlist.fromJson(data),
    );
  }

  Future<ApiResponse<Wishlist>> removeFromWishlist(String productId) async {
    return await _apiService.delete<Wishlist>(
      '${AppConstants.removeFromWishlist}/$productId',
      requiresAuth: true,
      fromJson: (data) => Wishlist.fromJson(data),
    );
  }

  Future<ApiResponse<Wishlist>> clearWishlist() async {
    return await _apiService.delete<Wishlist>(
      AppConstants.clearWishlist,
      requiresAuth: true,
      fromJson: (data) => Wishlist.fromJson(data),
    );
  }
}
