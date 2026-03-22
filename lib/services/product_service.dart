import 'package:flutter/foundation.dart' show debugPrint;
import 'package:get/get.dart';

import '../core/constants/app_constants.dart';
import '../data/models/api_response.dart';
import '../data/models/product_model.dart';
import '../data/models/category_model.dart';
import '../data/models/review_model.dart';
import 'api_service_interface.dart';

class ProductService extends GetxService {
  final ApiServiceInterface _apiService;

  ProductService({required ApiServiceInterface apiService}) : _apiService = apiService;

  Future<ApiResponse<ProductsResponse>> getProducts({
    int page = 1,
    int limit = 12,
    String? categoryId,
    String? color,
    String? size,
    double? minPrice,
    double? maxPrice,
    String? sort,
    String? search,
  }) async {
    final Map<String, dynamic> queryParams = {
      'page': page.toString(),
      'limit': limit.toString(),
    };

    if (categoryId != null) queryParams['categoryId'] = categoryId;
    if (color != null) queryParams['color'] = color;
    if (size != null) queryParams['size'] = size;
    if (minPrice != null) queryParams['minPrice'] = minPrice.toString();
    if (maxPrice != null) queryParams['maxPrice'] = maxPrice.toString();
    if (sort != null) queryParams['sort'] = sort;
    if (search != null) queryParams['search'] = search;

    return await _apiService.get<ProductsResponse>(
      AppConstants.products,
      queryParams: queryParams,
      requiresAuth: false,
      fromJson: (data) {
        debugPrint('Get products API response: $data');
        return ProductsResponse.fromJson(data);
      },
    );
  }

  Future<ApiResponse<Product>> getProduct(String id) async {
    return await _apiService.get<Product>(
      '${AppConstants.products}/$id',
      requiresAuth: false,
      fromJson: (data) {
        debugPrint('Get product API response: $data');
        
        if (data is Map<String, dynamic>) {
          if (data.containsKey('data') && data['data'] is Map<String, dynamic>) {
            // Format: {success: true, data: {...}}
            return Product.fromJson(data['data']);
          } else {
            // Direct product data
            return Product.fromJson(data);
          }
        } else {
          // Fallback
          debugPrint('Unexpected product response format: $data');
          return Product.empty();
        }
      },
    );
  }

  Future<ApiResponse<List<Category>>> getCategories() async {
    return await _apiService.get<List<Category>>(
      AppConstants.categories,
      requiresAuth: false,
      fromJson: (data) {
        debugPrint('Categories API response: $data');
        
        if (data is Map<String, dynamic> && data.containsKey('data') && data['data'] is List) {
          // Format: {success: true, count: 10, data: [{...}, {...}]}
          return List<Category>.from(
            (data['data'] as List).map((x) => Category.fromJson(x)),
          );
        } else if (data is List) {
          // Direct list format
          return List<Category>.from(
            data.map((x) => Category.fromJson(x)),
          );
        } else {
          // Fallback
          debugPrint('Unexpected categories response format: $data');
          return <Category>[];
        }
      },
    );
  }

  Future<ApiResponse<Category>> getCategory(String id) async {
    return await _apiService.get<Category>(
      '${AppConstants.categories}/$id',
      requiresAuth: false,
      fromJson: (data) {
        debugPrint('Get category API response: $data');
        
        if (data is Map<String, dynamic>) {
          if (data.containsKey('data') && data['data'] is Map<String, dynamic>) {
            // Format: {success: true, data: {...}}
            return Category.fromJson(data['data']);
          } else {
            // Direct category data
            return Category.fromJson(data);
          }
        } else {
          // Fallback
          debugPrint('Unexpected category response format: $data');
          return Category.empty();
        }
      },
    );
  }

  Future<ApiResponse<ReviewsResponse>> getProductReviews(
    String productId, {
    int page = 1,
    int limit = 10,
    String sort = 'newest',
  }) async {
    final Map<String, dynamic> queryParams = {
      'page': page.toString(),
      'limit': limit.toString(),
      'sort': sort,
    };

    return await _apiService.get<ReviewsResponse>(
      '${AppConstants.reviews}/$productId',
      queryParams: queryParams,
      requiresAuth: false,
      fromJson: (data) {
        debugPrint('Get product reviews API response: $data');
        return ReviewsResponse.fromJson(data);
      },
    );
  }

  Future<ApiResponse<Review>> addReview(
    String productId,
    int rating,
    String comment,
  ) async {
    return await _apiService.post<Review>(
      '${AppConstants.reviews}/$productId',
      body: {
        'rating': rating,
        'comment': comment,
      },
      requiresAuth: true,
      fromJson: (data) {
        debugPrint('Add review API response: $data');
        
        if (data is Map<String, dynamic>) {
          if (data.containsKey('data') && data['data'] is Map<String, dynamic>) {
            // Format: {success: true, data: {...}}
            return Review.fromJson(data['data']);
          } else {
            // Direct review data
            return Review.fromJson(data);
          }
        } else {
          // Fallback
          debugPrint('Unexpected add review response format: $data');
          return Review.empty();
        }
      },
    );
  }

  Future<ApiResponse<bool>> deleteReview(String reviewId) async {
    return await _apiService.delete<bool>(
      '${AppConstants.reviews}/$reviewId',
      requiresAuth: true,
      fromJson: (data) {
        debugPrint('Delete review API response: $data');
        return true;
      },
    );
  }

  Future<ApiResponse<List<Product>>> searchProducts({
    required String query,
    String? category,
    double? minPrice,
    double? maxPrice,
    String? color,
    String? size,
    String sort = 'relevance',
    int page = 1,
    int limit = 20,
  }) async {
    final Map<String, dynamic> queryParams = {
      'q': query,
      'page': page.toString(),
      'limit': limit.toString(),
      'sort': sort,
    };

    if (category != null) queryParams['category'] = category;
    if (minPrice != null) queryParams['minPrice'] = minPrice.toString();
    if (maxPrice != null) queryParams['maxPrice'] = maxPrice.toString();
    if (color != null) queryParams['color'] = color;
    if (size != null) queryParams['size'] = size;

    return await _apiService.get<List<Product>>(
      AppConstants.search,
      queryParams: queryParams,
      requiresAuth: false,
      fromJson: (data) {
        debugPrint('Search API response: $data');
        
        if (data is Map<String, dynamic> && data.containsKey('data') && data['data'] is List) {
          // Format: {success: true, count: 10, data: [{...}, {...}]}
          return List<Product>.from(
            (data['data'] as List).map((x) => Product.fromJson(x)),
          );
        } else if (data is List) {
          // Direct list format
          return List<Product>.from(
            data.map((x) => Product.fromJson(x)),
          );
        } else {
          // Fallback
          debugPrint('Unexpected search response format: $data');
          return <Product>[];
        }
      },
    );
  }

  Future<ApiResponse<List<String>>> getSearchSuggestions(String query) async {
    return await _apiService.get<List<String>>(
      AppConstants.searchSuggestions,
      queryParams: {'q': query},
      requiresAuth: false,
      fromJson: (data) {
        debugPrint('Search suggestions API response: $data');
        
        if (data is Map<String, dynamic> && data.containsKey('data') && data['data'] is List) {
          // Format: {success: true, data: ["suggestion1", "suggestion2"]}
          return List<String>.from(data['data'] as List);
        } else if (data is List) {
          // Direct list format
          return List<String>.from(data);
        } else {
          // Fallback
          debugPrint('Unexpected search suggestions response format: $data');
          return <String>[];
        }
      },
    );
  }

  Future<ApiResponse<List<String>>> getTrendingSearches() async {
    return await _apiService.get<List<String>>(
      AppConstants.trendingSearches,
      requiresAuth: false,
      fromJson: (data) {
        debugPrint('Trending searches API response: $data');
        
        if (data is Map<String, dynamic> && data.containsKey('data') && data['data'] is List) {
          // Format: {success: true, data: ["trend1", "trend2"]}
          return List<String>.from(data['data'] as List);
        } else if (data is List) {
          // Direct list format
          return List<String>.from(data);
        } else {
          // Fallback
          debugPrint('Unexpected trending searches response format: $data');
          return <String>[];
        }
      },
    );
  }
}
