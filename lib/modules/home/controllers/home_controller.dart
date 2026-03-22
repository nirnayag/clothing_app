import 'package:get/get.dart';

import '../../../core/utils/base_controller.dart';
import '../../../data/models/banner_model.dart';
import '../../../data/models/category_model.dart';
import '../../../data/models/product_model.dart';
import '../../../services/banner_service.dart';
import '../../../services/product_service.dart';

class HomeController extends BaseController {
  final ProductService _productService;
  final BannerService _bannerService;

  final RxList<Banner> banners = <Banner>[].obs;
  final RxList<Category> categories = <Category>[].obs;
  final RxList<Product> featuredProducts = <Product>[].obs;
  final RxList<Product> newArrivals = <Product>[].obs;
  final RxList<Product> bestSellers = <Product>[].obs;

  HomeController({
    required ProductService productService,
    required BannerService bannerService,
  })  : _productService = productService,
        _bannerService = bannerService;

  @override
  void onInit() {
    super.onInit();
    fetchHomeData();
  }

  Future<void> fetchHomeData() async {
    startLoading();
    try {
      await Future.wait([
        fetchBanners(),
        fetchCategories(),
        fetchFeaturedProducts(),
        fetchNewArrivals(),
        fetchBestSellers(),
      ]);
    } catch (e) {
      setError('Failed to fetch home data: $e');
    } finally {
      stopLoading();
    }
  }

  Future<void> fetchBanners() async {
    try {
      final response = await _bannerService.getBanners();
      if (response.success && response.data != null) {
        banners.value = response.data!;
      } else {
        setError(response.message);
      }
    } catch (e) {
      setError('Failed to fetch banners: $e');
    }
  }

  Future<void> fetchCategories() async {
    try {
      final response = await _productService.getCategories();
      if (response.success && response.data != null) {
        categories.value = response.data!;
      } else {
        setError(response.message);
      }
    } catch (e) {
      setError('Failed to fetch categories: $e');
    }
  }

  Future<void> fetchFeaturedProducts() async {
    try {
      final response = await _productService.getProducts(
        limit: 10,
        sort: 'featured',
      );
      if (response.success && response.data != null) {
        featuredProducts.value = response.data!.products;
      } else {
        setError(response.message);
      }
    } catch (e) {
      setError('Failed to fetch featured products: $e');
    }
  }

  Future<void> fetchNewArrivals() async {
    try {
      final response = await _productService.getProducts(
        limit: 10,
        sort: 'newest',
      );
      if (response.success && response.data != null) {
        newArrivals.value = response.data!.products;
      } else {
        setError(response.message);
      }
    } catch (e) {
      setError('Failed to fetch new arrivals: $e');
    }
  }

  Future<void> fetchBestSellers() async {
    try {
      final response = await _productService.getProducts(
        limit: 10,
        sort: 'bestselling',
      );
      if (response.success && response.data != null) {
        bestSellers.value = response.data!.products;
      } else {
        setError(response.message);
      }
    } catch (e) {
      setError('Failed to fetch best sellers: $e');
    }
  }

  void trackBannerView(String bannerId) {
    _bannerService.trackBannerView(bannerId);
  }

  void trackBannerClick(String bannerId) {
    _bannerService.trackBannerClick(bannerId);
  }
}
