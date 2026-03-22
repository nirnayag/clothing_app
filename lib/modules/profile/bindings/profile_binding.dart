import 'package:get/get.dart';

import '../../../services/auth_service.dart';
import '../controllers/profile_controller.dart';

class ProfileBinding extends Bindings {
  @override
  void dependencies() {
    // Controllers
    Get.lazyPut<ProfileController>(
      () => ProfileController(authService: Get.find<AuthService>()),
    );
  }
}
