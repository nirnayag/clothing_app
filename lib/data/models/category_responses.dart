import 'category_model.dart';

/// Base class for all category-related API responses
class BaseCategoryResponse {
  final bool success;
  final String message;

  BaseCategoryResponse({
    required this.success,
    required this.message,
  });

  factory BaseCategoryResponse.fromJson(Map<String, dynamic> json) {
    return BaseCategoryResponse(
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

/// Response for the get categories endpoint
/// GET /api/v1/categories
class GetCategoriesResponse extends BaseCategoryResponse {
  final int count;
  final List<Category> data;

  GetCategoriesResponse({
    required bool success,
    String message = 'Success',
    required this.count,
    required this.data,
  }) : super(success: success, message: message);

  factory GetCategoriesResponse.fromJson(Map<String, dynamic> json) {
    List<Category> categoriesList = [];
    if (json['data'] != null && json['data'] is List) {
      categoriesList = List<Category>.from(
        (json['data'] as List).map((x) => Category.fromJson(x))
      );
    }

    return GetCategoriesResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? 'Success',
      count: json['count'] ?? categoriesList.length,
      data: categoriesList,
    );
  }

  @override
  Map<String, dynamic> toJson() {
    final baseJson = super.toJson();
    return {
      ...baseJson,
      'count': count,
      'data': data.map((category) => category.toJson()).toList(),
    };
  }
}

/// Response for the get category endpoint
/// GET /api/v1/categories/:id
class GetCategoryResponse extends BaseCategoryResponse {
  final Category data;

  GetCategoryResponse({
    required bool success,
    String message = 'Success',
    required this.data,
  }) : super(success: success, message: message);

  factory GetCategoryResponse.fromJson(Map<String, dynamic> json) {
    return GetCategoryResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? 'Success',
      data: json['data'] != null 
        ? Category.fromJson(json['data']) 
        : Category.empty(),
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

/// Response for the create category endpoint
/// POST /api/v1/categories
class CreateCategoryResponse extends BaseCategoryResponse {
  final Category data;

  CreateCategoryResponse({
    required bool success,
    required String message,
    required this.data,
  }) : super(success: success, message: message);

  factory CreateCategoryResponse.fromJson(Map<String, dynamic> json) {
    return CreateCategoryResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: json['data'] != null 
        ? Category.fromJson(json['data']) 
        : Category.empty(),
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

/// Response for the update category endpoint
/// PUT /api/v1/categories/:id
class UpdateCategoryResponse extends BaseCategoryResponse {
  final Category data;

  UpdateCategoryResponse({
    required bool success,
    required String message,
    required this.data,
  }) : super(success: success, message: message);

  factory UpdateCategoryResponse.fromJson(Map<String, dynamic> json) {
    return UpdateCategoryResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: json['data'] != null 
        ? Category.fromJson(json['data']) 
        : Category.empty(),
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

/// Response for the delete category endpoint
/// DELETE /api/v1/categories/:id
class DeleteCategoryResponse extends BaseCategoryResponse {
  DeleteCategoryResponse({
    required bool success,
    required String message,
  }) : super(success: success, message: message);

  factory DeleteCategoryResponse.fromJson(Map<String, dynamic> json) {
    return DeleteCategoryResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
    );
  }
}
