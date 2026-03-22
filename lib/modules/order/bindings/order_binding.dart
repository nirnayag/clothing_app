import 'package:get/get.dart';

import '../../../services/order_service.dart';
import '../../../services/payment_service.dart';
import '../../../services/razorpay_service.dart';
import '../controllers/order_controller.dart';
import '../controllers/checkout_controller.dart';

class OrderBinding extends Bindings {
  @override
  void dependencies() {
    // Services
    Get.lazyPut<OrderService>(
      () => OrderService(apiService: Get.find()),
      fenix: true,
    );
    
    Get.lazyPut<PaymentService>(
      () => PaymentService(apiService: Get.find()),
      fenix: true,
    );
    
    Get.lazyPut<RazorpayService>(
      () => RazorpayService(),
      fenix: true,
    );
    
    // Controllers
    Get.lazyPut<OrderController>(
      () => OrderController(orderService: Get.find<OrderService>()),
    );
    
    Get.lazyPut<CheckoutController>(
      () => CheckoutController(
        orderService: Get.find<OrderService>(),
        paymentService: Get.find<PaymentService>(),
        cartController: Get.find(),
        razorpayService: Get.find<RazorpayService>(),
      ),
    );
  }
}
