import 'product_model.dart';

/// Base class for all product-related API responses
class BaseProductResponse {
  final bool success;
  final String message;

  BaseProductResponse({
    required this.success,
    required this.message,
  });

  factory BaseProductResponse.fromJson(Map<String, dynamic> json) {
    return BaseProductResponse(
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

/// Response for the get products endpoint
/// GET /api/v1/products
class GetProductsResponse extends BaseProductResponse {
  final int count;
  final int total;
  final int page;
  final int pages;
  final List<Product> data;

  GetProductsResponse({
    required bool success,
    String message = 'Success',
    required this.count,
    required this.total,
    required this.page,
    required this.pages,
    required this.data,
  }) : super(success: success, message: message);

  factory GetProductsResponse.fromJson(Map<String, dynamic> json) {
    List<Product> productsList = [];
    if (json['data'] != null && json['data'] is List) {
      productsList = List<Product>.from(
        (json['data'] as List).map((x) => Product.fromJson(x))
      );
    }

    return GetProductsResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? 'Success',
      count: json['count'] ?? productsList.length,
      total: json['total'] ?? productsList.length,
      page: json['page'] ?? 1,
      pages: json['pages'] ?? 1,
      data: productsList,
    );
  }

  @override
  Map<String, dynamic> toJson() {
    final baseJson = super.toJson();
    return {
      ...baseJson,
      'count': count,
      'total': total,
      'page': page,
      'pages': pages,
      'data': data.map((product) => product.toJson()).toList(),
    };
  }
}

/// Response for the get product endpoint
/// GET /api/v1/products/:id
class GetProductResponse extends BaseProductResponse {
  final Product data;

  GetProductResponse({
    required bool success,
    String message = 'Success',
    required this.data,
  }) : super(success: success, message: message);

  factory GetProductResponse.fromJson(Map<String, dynamic> json) {
    return GetProductResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? 'Success',
      data: json['data'] != null 
        ? Product.fromJson(json['data']) 
        : Product.empty(),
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

/// Response for the create product endpoint
/// POST /api/v1/products
class CreateProductResponse extends BaseProductResponse {
  final Product data;

  CreateProductResponse({
    required bool success,
    required String message,
    required this.data,
  }) : super(success: success, message: message);

  factory CreateProductResponse.fromJson(Map<String, dynamic> json) {
    return CreateProductResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: json['data'] != null 
        ? Product.fromJson(json['data']) 
        : Product.empty(),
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

/// Response for the update product endpoint
/// PUT /api/v1/products/:id
class UpdateProductResponse extends BaseProductResponse {
  final Product data;

  UpdateProductResponse({
    required bool success,
    required String message,
    required this.data,
  }) : super(success: success, message: message);

  factory UpdateProductResponse.fromJson(Map<String, dynamic> json) {
    return UpdateProductResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: json['data'] != null 
        ? Product.fromJson(json['data']) 
        : Product.empty(),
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

/// Response for the delete product endpoint
/// DELETE /api/v1/products/:id
class DeleteProductResponse extends BaseProductResponse {
  DeleteProductResponse({
    required bool success,
    required String message,
  }) : super(success: success, message: message);

  factory DeleteProductResponse.fromJson(Map<String, dynamic> json) {
    return DeleteProductResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
    );
  }
}
