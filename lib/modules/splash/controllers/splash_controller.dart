import 'package:get/get.dart';

import '../../../routes/app_pages.dart';
import '../../../services/auth_service.dart';

class SplashController extends GetxController {
  final AuthService _authService;

  SplashController({required AuthService authService}) : _authService = authService;

  @override
  void onInit() {
    super.onInit();
    _checkAuthStatus();
  }

  Future<void> _checkAuthStatus() async {
    // Add a small delay for splash screen visibility
    await Future.delayed(const Duration(seconds: 2));
    
    // For testing purposes, uncomment the line below to go to the token test screen
    // Get.offAllNamed(Routes.TOKEN_TEST);
    // return;
    
    // Check if token exists and is valid
    final hasToken = await _authService.hasValidToken();
    final isLoggedIn = await _authService.isLoggedIn();
    
    if (hasToken && isLoggedIn) {
      // Token exists and user is logged in, navigate to home
      Get.offAllNamed(Routes.HOME);
    } else {
      // No token or not logged in, navigate to login
      Get.offAllNamed(Routes.LOGIN);
    }
  }
}
