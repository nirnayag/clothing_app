import 'package:flutter/foundation.dart' show debugPrint;
import 'package:get/get.dart';

import '../core/constants/app_constants.dart';
import '../data/models/api_response.dart';
import '../data/models/cart_model.dart';
import 'api_service_interface.dart';

class CartService extends GetxService {
  final ApiServiceInterface _apiService;

  CartService({required ApiServiceInterface apiService}) : _apiService = apiService;

  Future<ApiResponse<Cart>> getCart() async {
    return await _apiService.get<Cart>(
      AppConstants.cart,
      requiresAuth: true,
      fromJson: (data) {
        debugPrint('Cart API response: $data');
        
        if (data is Map<String, dynamic> && data.containsKey('data')) {
          // Format: {success: true, data: {...}}
          return Cart.fromJson(data['data']);
        } else if (data is Map<String, dynamic>) {
          // Direct cart data
          return Cart.fromJson(data);
        } else {
          // Fallback
          debugPrint('Unexpected cart response format: $data');
          return Cart.empty();
        }
      },
    );
  }

  Future<ApiResponse<Cart>> addToCart({
    required String productId,
    required int quantity,
    required String size,
    required String color,
  }) async {
    return await _apiService.post<Cart>(
      AppConstants.addToCart,
      body: {
        'productId': productId,
        'quantity': quantity,
        'size': size,
        'color': color,
      },
      requiresAuth: true,
      fromJson: (data) {
        debugPrint('Add to cart API response: $data');
        
        if (data is Map<String, dynamic> && data.containsKey('data')) {
          // Format: {success: true, data: {...}}
          return Cart.fromJson(data['data']);
        } else if (data is Map<String, dynamic>) {
          // Direct cart data
          return Cart.fromJson(data);
        } else {
          // Fallback
          debugPrint('Unexpected add to cart response format: $data');
          return Cart.empty();
        }
      },
    );
  }

  Future<ApiResponse<Cart>> updateCartItem({
    required String itemId,
    required int quantity,
  }) async {
    return await _apiService.put<Cart>(
      AppConstants.updateCart,
      body: {
        'itemId': itemId,
        'quantity': quantity,
      },
      requiresAuth: true,
      fromJson: (data) {
        debugPrint('Update cart item API response: $data');
        
        if (data is Map<String, dynamic> && data.containsKey('data')) {
          // Format: {success: true, data: {...}}
          return Cart.fromJson(data['data']);
        } else if (data is Map<String, dynamic>) {
          // Direct cart data
          return Cart.fromJson(data);
        } else {
          // Fallback
          debugPrint('Unexpected update cart response format: $data');
          return Cart.empty();
        }
      },
    );
  }

  Future<ApiResponse<Cart>> removeFromCart(String itemId) async {
    return await _apiService.delete<Cart>(
      '${AppConstants.removeFromCart}/$itemId',
      requiresAuth: true,
      fromJson: (data) {
        debugPrint('Remove from cart API response: $data');
        
        if (data is Map<String, dynamic> && data.containsKey('data')) {
          // Format: {success: true, data: {...}}
          return Cart.fromJson(data['data']);
        } else if (data is Map<String, dynamic>) {
          // Direct cart data
          return Cart.fromJson(data);
        } else {
          // Fallback
          debugPrint('Unexpected remove from cart response format: $data');
          return Cart.empty();
        }
      },
    );
  }

  Future<ApiResponse<Cart>> clearCart() async {
    return await _apiService.delete<Cart>(
      AppConstants.clearCart,
      requiresAuth: true,
      fromJson: (data) {
        debugPrint('Clear cart API response: $data');
        
        if (data is Map<String, dynamic> && data.containsKey('data')) {
          // Format: {success: true, data: {...}}
          return Cart.fromJson(data['data']);
        } else if (data is Map<String, dynamic>) {
          // Direct cart data
          return Cart.fromJson(data);
        } else {
          // Fallback
          debugPrint('Unexpected clear cart response format: $data');
          return Cart.empty();
        }
      },
    );
  }
}
