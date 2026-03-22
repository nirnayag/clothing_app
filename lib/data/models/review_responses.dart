import 'review_model.dart';

/// Base class for all review-related API responses
class BaseReviewResponse {
  final bool success;
  final String message;

  BaseReviewResponse({
    required this.success,
    required this.message,
  });

  factory BaseReviewResponse.fromJson(Map<String, dynamic> json) {
    return BaseReviewResponse(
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

/// Response for the get reviews endpoint
/// GET /api/v1/reviews
class GetReviewsResponse extends BaseReviewResponse {
  final int count;
  final List<Review> data;

  GetReviewsResponse({
    required bool success,
    String message = 'Success',
    required this.count,
    required this.data,
  }) : super(success: success, message: message);

  factory GetReviewsResponse.fromJson(Map<String, dynamic> json) {
    List<Review> reviewsList = [];
    if (json['data'] != null && json['data'] is List) {
      reviewsList = List<Review>.from(
        (json['data'] as List).map((x) => Review.fromJson(x))
      );
    }

    return GetReviewsResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? 'Success',
      count: json['count'] ?? reviewsList.length,
      data: reviewsList,
    );
  }

  @override
  Map<String, dynamic> toJson() {
    final baseJson = super.toJson();
    return {
      ...baseJson,
      'count': count,
      'data': data.map((review) => review.toJson()).toList(),
    };
  }
}

/// Response for the get product reviews endpoint
/// GET /api/v1/products/:id/reviews
class GetProductReviewsResponse extends BaseReviewResponse {
  final int count;
  final List<Review> data;
  final double averageRating;

  GetProductReviewsResponse({
    required bool success,
    String message = 'Success',
    required this.count,
    required this.data,
    required this.averageRating,
  }) : super(success: success, message: message);

  factory GetProductReviewsResponse.fromJson(Map<String, dynamic> json) {
    List<Review> reviewsList = [];
    if (json['data'] != null && json['data'] is List) {
      reviewsList = List<Review>.from(
        (json['data'] as List).map((x) => Review.fromJson(x))
      );
    }

    return GetProductReviewsResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? 'Success',
      count: json['count'] ?? reviewsList.length,
      data: reviewsList,
      averageRating: (json['averageRating'] ?? 0).toDouble(),
    );
  }

  @override
  Map<String, dynamic> toJson() {
    final baseJson = super.toJson();
    return {
      ...baseJson,
      'count': count,
      'data': data.map((review) => review.toJson()).toList(),
      'averageRating': averageRating,
    };
  }
}

/// Response for the add review endpoint
/// POST /api/v1/products/:id/reviews
class AddReviewResponse extends BaseReviewResponse {
  final Review data;

  AddReviewResponse({
    required bool success,
    required String message,
    required this.data,
  }) : super(success: success, message: message);

  factory AddReviewResponse.fromJson(Map<String, dynamic> json) {
    return AddReviewResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: json['data'] != null 
        ? Review.fromJson(json['data']) 
        : Review.empty(),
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

/// Response for the update review endpoint
/// PUT /api/v1/reviews/:id
class UpdateReviewResponse extends BaseReviewResponse {
  final Review data;

  UpdateReviewResponse({
    required bool success,
    required String message,
    required this.data,
  }) : super(success: success, message: message);

  factory UpdateReviewResponse.fromJson(Map<String, dynamic> json) {
    return UpdateReviewResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: json['data'] != null 
        ? Review.fromJson(json['data']) 
        : Review.empty(),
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

/// Response for the delete review endpoint
/// DELETE /api/v1/reviews/:id
class DeleteReviewResponse extends BaseReviewResponse {
  DeleteReviewResponse({
    required bool success,
    required String message,
  }) : super(success: success, message: message);

  factory DeleteReviewResponse.fromJson(Map<String, dynamic> json) {
    return DeleteReviewResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
    );
  }
}
