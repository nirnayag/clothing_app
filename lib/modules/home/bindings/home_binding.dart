import 'package:get/get.dart';

import '../../../services/banner_service.dart';
import '../../../services/product_service.dart';
import '../controllers/home_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    // Controllers only - services are already initialized in GlobalBinding
    Get.lazyPut<HomeController>(
      () => HomeController(
        productService: Get.find<ProductService>(),
        bannerService: Get.find<BannerService>(),
      ),
    );
  }
}
