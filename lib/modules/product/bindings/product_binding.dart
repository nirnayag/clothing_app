import 'package:get/get.dart';

import '../../../services/product_service.dart';
import '../controllers/product_controller.dart';

class ProductBinding extends Bindings {
  @override
  void dependencies() {
    // Services
    Get.lazyPut<ProductService>(
      () => ProductService(apiService: Get.find()),
      fenix: true,
    );
    
    // Controllers
    Get.lazyPut<ProductController>(
      () => ProductController(productService: Get.find<ProductService>()),
    );
  }
}
