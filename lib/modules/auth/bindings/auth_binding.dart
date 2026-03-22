import 'package:get/get.dart';

import '../../../services/auth_service.dart';
import '../controllers/auth_controller.dart';
import '../controllers/otp_controller.dart';

class AuthBinding extends Bindings {
  @override
  void dependencies() {
    // Controllers only - services are already initialized in GlobalBinding
    Get.lazyPut<AuthController>(
      () => AuthController(authService: Get.find<AuthService>()),
      fenix: true,
    );
    
    Get.lazyPut<OtpController>(
      () => OtpController(authController: Get.find<AuthController>()),
    );
  }
}
