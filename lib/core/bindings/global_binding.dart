import 'package:get/get.dart';

import '../../core/constants/app_constants.dart';
import '../../data/repositories/hive_repository.dart';
import '../../services/auth_service.dart';
import '../../services/banner_service.dart';
import '../../services/cart_service.dart';
import '../../services/connectivity_service.dart';
import '../../services/curl_api_service.dart';
import '../../services/order_service.dart';
import '../../services/payment_service.dart';
import '../../services/product_service.dart';
import '../../services/razorpay_service.dart';
import '../../services/wishlist_service.dart';
import '../../modules/cart/controllers/cart_controller.dart';
import '../../modules/wishlist/controllers/wishlist_controller.dart';

class GlobalBinding extends Bindings {
  @override
  void dependencies() {
    // Initialize repository
    HiveRepository.init();
    
    // Core Services
    final connectivityService = ConnectivityService();
    Get.put<ConnectivityService>(connectivityService, permanent: true);
    
    final hiveRepository = HiveRepository();
    Get.put<HiveRepository>(hiveRepository, permanent: true);
    
    final curlApiService = CurlApiService(
      baseUrl: AppConstants.baseUrl,
      hiveRepository: hiveRepository,
      connectivityService: connectivityService,
    );
    Get.put<CurlApiService>(curlApiService, permanent: true);
    
    Get.put<AuthService>(
      AuthService(
        apiService: curlApiService,
        hiveRepository: hiveRepository,
      ),
      permanent: true,
    );
    
    // Feature Services
    Get.put<ProductService>(
      ProductService(apiService: curlApiService),
      permanent: true,
    );
    
    Get.put<BannerService>(
      BannerService(apiService: curlApiService),
      permanent: true,
    );
    
    // Cart Service and Controller
    final cartService = CartService(apiService: curlApiService);
    Get.put<CartService>(cartService, permanent: true);
    
    Get.put<CartController>(
      CartController(cartService: cartService),
      permanent: true,
    );
    
    // Wishlist Service and Controller
    final wishlistService = WishlistService(apiService: curlApiService);
    Get.put<WishlistService>(wishlistService, permanent: true);
    
    Get.put<WishlistController>(
      WishlistController(wishlistService: wishlistService),
      permanent: true,
    );
    
    // Order and Payment Services
    final orderService = OrderService(apiService: curlApiService);
    Get.put<OrderService>(orderService, permanent: true);
    
    final paymentService = PaymentService(apiService: curlApiService);
    Get.put<PaymentService>(paymentService, permanent: true);
    
    // Razorpay Service
    final razorpayService = RazorpayService();
    Get.put<RazorpayService>(razorpayService, permanent: true);
  }
}
