import 'package:get/get.dart';

import '../../../services/wishlist_service.dart';
import '../controllers/wishlist_controller.dart';

class WishlistBinding extends Bindings {
  @override
  void dependencies() {
    // Services
    Get.lazyPut<WishlistService>(
      () => WishlistService(apiService: Get.find()),
      fenix: true,
    );
    
    // Controllers
    Get.lazyPut<WishlistController>(
      () => WishlistController(wishlistService: Get.find<WishlistService>()),
      fenix: true,
    );
  }
}
