import 'cart_model.dart';

/// Base class for all cart-related API responses
class BaseCartResponse {
  final bool success;
  final String message;

  BaseCartResponse({
    required this.success,
    required this.message,
  });

  factory BaseCartResponse.fromJson(Map<String, dynamic> json) {
    return BaseCartResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'message': message,
    };
  }
}

/// Response for the get cart endpoint
/// GET /api/v1/cart
class GetCartResponse extends BaseCartResponse {
  final Cart data;

  GetCartResponse({
    required bool success,
    String message = 'Success',
    required this.data,
  }) : super(success: success, message: message);

  factory GetCartResponse.fromJson(Map<String, dynamic> json) {
    return GetCartResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? 'Success',
      data: json['data'] != null 
        ? Cart.fromJson(json['data']) 
        : Cart.empty(),
    );
  }

  @override
  Map<String, dynamic> toJson() {
    final baseJson = super.toJson();
    return {
      ...baseJson,
      'data': data.toJson(),
    };
  }
}

/// Response for the add to cart endpoint
/// POST /api/v1/cart
class AddToCartResponse extends BaseCartResponse {
  final Cart data;

  AddToCartResponse({
    required bool success,
    required String message,
    required this.data,
  }) : super(success: success, message: message);

  factory AddToCartResponse.fromJson(Map<String, dynamic> json) {
    return AddToCartResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: json['data'] != null 
        ? Cart.fromJson(json['data']) 
        : Cart.empty(),
    );
  }

  @override
  Map<String, dynamic> toJson() {
    final baseJson = super.toJson();
    return {
      ...baseJson,
      'data': data.toJson(),
    };
  }
}

/// Response for the update cart endpoint
/// PUT /api/v1/cart/:itemId
class UpdateCartResponse extends BaseCartResponse {
  final Cart data;

  UpdateCartResponse({
    required bool success,
    required String message,
    required this.data,
  }) : super(success: success, message: message);

  factory UpdateCartResponse.fromJson(Map<String, dynamic> json) {
    return UpdateCartResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: json['data'] != null 
        ? Cart.fromJson(json['data']) 
        : Cart.empty(),
    );
  }

  @override
  Map<String, dynamic> toJson() {
    final baseJson = super.toJson();
    return {
      ...baseJson,
      'data': data.toJson(),
    };
  }
}

/// Response for the remove from cart endpoint
/// DELETE /api/v1/cart/:itemId
class RemoveFromCartResponse extends BaseCartResponse {
  final Cart data;

  RemoveFromCartResponse({
    required bool success,
    required String message,
    required this.data,
  }) : super(success: success, message: message);

  factory RemoveFromCartResponse.fromJson(Map<String, dynamic> json) {
    return RemoveFromCartResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: json['data'] != null 
        ? Cart.fromJson(json['data']) 
        : Cart.empty(),
    );
  }

  @override
  Map<String, dynamic> toJson() {
    final baseJson = super.toJson();
    return {
      ...baseJson,
      'data': data.toJson(),
    };
  }
}

/// Response for the clear cart endpoint
/// DELETE /api/v1/cart
class ClearCartResponse extends BaseCartResponse {
  ClearCartResponse({
    required bool success,
    required String message,
  }) : super(success: success, message: message);

  factory ClearCartResponse.fromJson(Map<String, dynamic> json) {
    return ClearCartResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
    );
  }
}
