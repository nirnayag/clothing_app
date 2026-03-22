import 'package:get/get.dart';

import '../../../services/cart_service.dart';
import '../controllers/cart_controller.dart';

class CartBinding extends Bindings {
  @override
  void dependencies() {
    // Services
    Get.lazyPut<CartService>(
      () => CartService(apiService: Get.find()),
      fenix: true,
    );
    
    // Controllers
    Get.lazyPut<CartController>(
      () => CartController(cartService: Get.find<CartService>()),
      fenix: true,
    );
  }
}
