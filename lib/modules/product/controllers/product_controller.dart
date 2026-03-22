import 'package:flutter/foundation.dart' show debugPrint;
import 'package:get/get.dart';

import '../../../core/utils/base_controller.dart';
import '../../../data/models/category_model.dart';
import '../../../data/models/product_model.dart';
import '../../../data/models/review_model.dart';
import '../../../services/product_service.dart';

class ProductController extends BaseController {
  final ProductService _productService;

  final RxList<Product> products = <Product>[].obs;
  final RxList<Category> categories = <Category>[].obs;
  final Rx<Product?> selectedProduct = Rx<Product?>(null);
  final RxInt currentPage = 1.obs;
  final RxInt totalPages = 1.obs;
  final RxInt totalProducts = 0.obs;
  final RxBool hasMoreData = true.obs;
  final RxString selectedCategoryId = ''.obs;
  final RxString selectedSort = 'newest'.obs;
  final RxDouble minPrice = 0.0.obs;
  final RxDouble maxPrice = 10000.0.obs;
  final RxList<String> selectedColors = <String>[].obs;
  final RxList<String> selectedSizes = <String>[].obs;
  final RxString searchQuery = ''.obs;
  
  // Reviews
  final RxList<Review> productReviews = <Review>[].obs;
  final RxBool isLoadingReviews = false.obs;
  final RxDouble averageRating = 0.0.obs;

  ProductController({required ProductService productService})
      : _productService = productService;

  @override
  void onInit() {
    super.onInit();
    fetchCategories();
    fetchProducts();
  }

  Future<void> fetchProducts({bool refresh = false}) async {
    if (refresh) {
      currentPage.value = 1;
      products.clear();
      hasMoreData.value = true;
    }

    if (!hasMoreData.value && !refresh) return;

    startLoading();
    try {
      final response = await _productService.getProducts(
        page: currentPage.value,
        limit: 12,
        categoryId: selectedCategoryId.value.isNotEmpty ? selectedCategoryId.value : null,
        color: selectedColors.isNotEmpty ? selectedColors.join(',') : null,
        size: selectedSizes.isNotEmpty ? selectedSizes.join(',') : null,
        minPrice: minPrice.value > 0 ? minPrice.value : null,
        maxPrice: maxPrice.value < 10000 ? maxPrice.value : null,
        sort: selectedSort.value,
        search: searchQuery.value.isNotEmpty ? searchQuery.value : null,
      );

      if (response.success && response.data != null) {
        if (refresh) {
          products.value = response.data!.products;
        } else {
          products.addAll(response.data!.products);
        }
        
        totalProducts.value = response.data!.totalProducts;
        totalPages.value = response.data!.totalPages;
        
        if (currentPage.value >= totalPages.value) {
          hasMoreData.value = false;
        } else {
          currentPage.value++;
        }
      } else {
        setError(response.message);
        showErrorSnackbar(message: response.message);
      }
    } catch (e) {
      setError('Failed to fetch products: $e');
      showErrorSnackbar(message: 'Failed to fetch products');
    } finally {
      stopLoading();
    }
  }

  Future<void> fetchCategories() async {
    startLoading();
    try {
      final response = await _productService.getCategories();
      if (response.success && response.data != null) {
        categories.value = response.data!;
      } else {
        setError(response.message);
      }
    } catch (e) {
      setError('Failed to fetch categories: $e');
    } finally {
      stopLoading();
    }
  }

  Future<void> fetchProductDetails(String productId) async {
    startLoading();
    try {
      debugPrint('Fetching product details for ID: $productId');
      final response = await _productService.getProduct(productId);
      if (response.success && response.data != null) {
        selectedProduct.value = response.data;
        debugPrint('Product details loaded successfully');
        debugPrint('Product name: ${response.data?.name}');
        debugPrint('Product sizes: ${response.data?.sizes}');
        debugPrint('Product colors: ${response.data?.colors}');
      } else {
        setError(response.message);
        showErrorSnackbar(message: response.message);
        debugPrint('Failed to load product details: ${response.message}');
      }
    } catch (e) {
      setError('Failed to fetch product details: $e');
      showErrorSnackbar(message: 'Failed to fetch product details');
    } finally {
      stopLoading();
    }
  }

  void setCategory(String categoryId) {
    // First update the selectedCategoryId value
    if (selectedCategoryId.value == categoryId) {
      selectedCategoryId.value = '';
    } else {
      selectedCategoryId.value = categoryId;
    }
    
    // Force UI update by triggering a refresh
    selectedCategoryId.refresh();
    
    // Then fetch products with the new filter
    fetchProducts(refresh: true);
    
    // Debug log to verify the value changed
    debugPrint('Selected category changed to: ${selectedCategoryId.value}');
  }

  void setSortOption(String sort) {
    selectedSort.value = sort;
    fetchProducts(refresh: true);
  }

  void setPriceRange(double min, double max) {
    minPrice.value = min;
    maxPrice.value = max;
    fetchProducts(refresh: true);
  }

  void toggleColorFilter(String color) {
    if (selectedColors.contains(color)) {
      selectedColors.remove(color);
    } else {
      selectedColors.add(color);
    }
    fetchProducts(refresh: true);
  }

  void toggleSizeFilter(String size) {
    if (selectedSizes.contains(size)) {
      selectedSizes.remove(size);
    } else {
      selectedSizes.add(size);
    }
    fetchProducts(refresh: true);
  }

  void search(String query) {
    searchQuery.value = query;
    fetchProducts(refresh: true);
  }

  void clearFilters() {
    selectedCategoryId.value = '';
    selectedSort.value = 'newest';
    minPrice.value = 0.0;
    maxPrice.value = 10000.0;
    selectedColors.clear();
    selectedSizes.clear();
    searchQuery.value = '';
    fetchProducts(refresh: true);
  }
  
  // Review methods
  Future<void> fetchProductReviews(String productId) async {
    isLoadingReviews.value = true;
    try {
      debugPrint('Fetching reviews for product: $productId');
      final response = await _productService.getProductReviews(productId);
      if (response.success && response.data != null) {
        productReviews.value = response.data!.reviews;
        averageRating.value = response.data!.averageRating;
        debugPrint('Fetched ${productReviews.length} reviews with average rating ${averageRating.value}');
      } else {
        setError(response.message);
        debugPrint('Error fetching reviews: ${response.message}');
      }
    } catch (e) {
      setError('Failed to fetch product reviews: $e');
      debugPrint('Exception fetching reviews: $e');
    } finally {
      isLoadingReviews.value = false;
      // Force UI update
      productReviews.refresh();
    }
  }
  
  Future<bool> addReview({
    required String productId,
    required int rating,
    required String comment,
  }) async {
    startLoading();
    try {
      debugPrint('Adding review for product: $productId, rating: $rating, comment: $comment');
      final response = await _productService.addReview(
        productId,
        rating,
        comment,
      );
      
      if (response.success && response.data != null) {
        // Add the new review to the list
        productReviews.add(response.data!);
        // Force UI update
        productReviews.refresh();
        // Recalculate average rating
        double sum = 0;
        for (var review in productReviews) {
          sum += review.rating;
        }
        averageRating.value = productReviews.isEmpty ? 0 : sum / productReviews.length;
        
        debugPrint('Review added successfully. New count: ${productReviews.length}');
        showSuccessSnackbar(message: 'Review added successfully');
        return true;
      } else {
        setError(response.message);
        showErrorSnackbar(message: response.message);
        debugPrint('Error adding review: ${response.message}');
        return false;
      }
    } catch (e) {
      setError('Failed to add review: $e');
      showErrorSnackbar(message: 'Failed to add review');
      debugPrint('Exception adding review: $e');
      return false;
    } finally {
      stopLoading();
    }
  }
}
