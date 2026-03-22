import 'user_model.dart';
import 'product_model.dart';

class Review {
  final String id;
  final dynamic user; // Can be User object or just the user ID
  final dynamic product; // Can be Product object or just the product ID
  final int rating;
  final String comment;
  final DateTime createdAt;
  final DateTime updatedAt;

  Review({
    required this.id,
    required this.user,
    required this.product,
    required this.rating,
    required this.comment,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Review.fromJson(Map<String, dynamic> json) {
    // Handle user which could be a full object or just an ID
    dynamic userObj;
    if (json['user'] != null) {
      if (json['user'] is Map<String, dynamic>) {
        userObj = User.fromJson(json['user']);
      } else {
        // If user is just an ID, store the ID
        userObj = json['user'].toString();
      }
    } else {
      userObj = User.empty();
    }

    // Handle product which could be a full object or just an ID
    dynamic productObj;
    if (json['product'] != null) {
      if (json['product'] is Map<String, dynamic>) {
        productObj = Product.fromJson(json['product']);
      } else {
        // If product is just an ID, store the ID
        productObj = json['product'].toString();
      }
    } else {
      productObj = '';
    }

    return Review(
      id: json['_id'] ?? json['id'] ?? '',
      user: userObj,
      product: productObj,
      rating: json['rating'] ?? 0,
      comment: json['comment'] ?? '',
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'])
          : DateTime.now(),
      updatedAt: json['updatedAt'] != null
          ? DateTime.parse(json['updatedAt'])
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'user': user is User ? user.toJson() : user,
      'product': product is Product ? product.toJson() : product,
      'rating': rating,
      'comment': comment,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      // For backward compatibility
      'id': id,
      'productId': product is Product ? product.id : product,
    };
  }
  
  // Helper methods for backward compatibility
  String get productId => product is Product ? product.id : product.toString();
  User get userObject => user is User ? user : User.empty();
  String get userName => user is User ? user.name : '';
  
  factory Review.empty() {
    return Review(
      id: '',
      user: User.empty(),
      product: '',
      rating: 0,
      comment: '',
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
  }
}

class ReviewsResponse {
  final bool success;
  final int count;
  final List<Review> data;
  final double averageRating;

  ReviewsResponse({
    required this.success,
    required this.count,
    required this.data,
    required this.averageRating,
  });

  factory ReviewsResponse.fromJson(Map<String, dynamic> json) {
    List<Review> reviewsList = [];
    if (json['data'] != null && json['data'] is List) {
      reviewsList = List<Review>.from(
        (json['data'] as List).map((x) => Review.fromJson(x))
      );
    }

    return ReviewsResponse(
      success: json['success'] ?? false,
      count: json['count'] ?? reviewsList.length,
      data: reviewsList,
      averageRating: (json['averageRating'] ?? 0).toDouble(),
    );
  }
  
  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'count': count,
      'data': data.map((review) => review.toJson()).toList(),
      'averageRating': averageRating,
    };
  }
  
  // For backward compatibility
  List<Review> get reviews => data;
  int get totalReviews => count;
  int get page => 1;
  int get limit => count;
  int get totalPages => 1;
}

class AddReviewRequest {
  final int rating;
  final String comment;

  AddReviewRequest({
    required this.rating,
    required this.comment,
  });

  Map<String, dynamic> toJson() {
    return {
      'rating': rating,
      'comment': comment,
    };
  }
}
