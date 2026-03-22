import 'wishlist_model.dart';

/// Base class for all wishlist-related API responses
class BaseWishlistResponse {
  final bool success;
  final String message;

  BaseWishlistResponse({
    required this.success,
    required this.message,
  });

  factory BaseWishlistResponse.fromJson(Map<String, dynamic> json) {
    return BaseWishlistResponse(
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

/// Response for the get wishlist endpoint
/// GET /api/v1/wishlist
class GetWishlistResponse extends BaseWishlistResponse {
  final Wishlist data;

  GetWishlistResponse({
    required bool success,
    String message = 'Success',
    required this.data,
  }) : super(success: success, message: message);

  factory GetWishlistResponse.fromJson(Map<String, dynamic> json) {
    return GetWishlistResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? 'Success',
      data: json['data'] != null 
        ? Wishlist.fromJson(json['data']) 
        : Wishlist.empty(),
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

/// Response for the add to wishlist endpoint
/// POST /api/v1/wishlist
class AddToWishlistResponse extends BaseWishlistResponse {
  final Wishlist data;

  AddToWishlistResponse({
    required bool success,
    required String message,
    required this.data,
  }) : super(success: success, message: message);

  factory AddToWishlistResponse.fromJson(Map<String, dynamic> json) {
    return AddToWishlistResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: json['data'] != null 
        ? Wishlist.fromJson(json['data']) 
        : Wishlist.empty(),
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

/// Response for the remove from wishlist endpoint
/// DELETE /api/v1/wishlist/:productId
class RemoveFromWishlistResponse extends BaseWishlistResponse {
  final Wishlist data;

  RemoveFromWishlistResponse({
    required bool success,
    required String message,
    required this.data,
  }) : super(success: success, message: message);

  factory RemoveFromWishlistResponse.fromJson(Map<String, dynamic> json) {
    return RemoveFromWishlistResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: json['data'] != null 
        ? Wishlist.fromJson(json['data']) 
        : Wishlist.empty(),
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

/// Response for the clear wishlist endpoint
/// DELETE /api/v1/wishlist
class ClearWishlistResponse extends BaseWishlistResponse {
  ClearWishlistResponse({
    required bool success,
    required String message,
  }) : super(success: success, message: message);

  factory ClearWishlistResponse.fromJson(Map<String, dynamic> json) {
    return ClearWishlistResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
    );
  }
}
