import 'package:get/get.dart';

import '../../../core/utils/base_controller.dart';
import '../../../data/models/user_model.dart';
import '../../../services/auth_service.dart';

class AuthController extends BaseController {
  final AuthService _authService;

  final RxBool isLoggedIn = false.obs;
  final Rx<User?> currentUser = Rx<User?>(null);
  final RxBool isNewUser = false.obs;

  AuthController({required AuthService authService})
    : _authService = authService;

  @override
  void onInit() {
    super.onInit();
    checkLoginStatus();
  }

  Future<void> checkLoginStatus() async {
    startLoading();
    try {
      isLoggedIn.value = await _authService.isLoggedIn();
      if (isLoggedIn.value) {
        currentUser.value = await _authService.getCurrentUser();

        // Refresh user data from API
        final response = await _authService.getProfile();
        if (response.success && response.data != null) {
          currentUser.value = response.data;
        }
      }
    } catch (e) {
      setError('Failed to check login status: $e');
    } finally {
      stopLoading();
    }
  }

  Future<bool> sendOtp(String phone) async {
    startLoading();
    try {
      final response = await _authService.sendOtp(phone);
      if (response.success) {
        showSuccessSnackbar(message: 'OTP sent successfully');
        return true;
      } else {
        setError(response.message);
        showErrorSnackbar(message: response.message);
        return false;
      }
    } catch (e) {
      setError('Failed to send OTP: $e');
      showErrorSnackbar(message: 'Failed to send OTP');
      return false;
    } finally {
      stopLoading();
    }
  }

  Future<bool> verifyOtp(String phone, String otp) async {
    startLoading();
    try {
      final response = await _authService.verifyOtp(phone, otp);
      
      if (response.success && response.data != null) {
        // Set controller state based on response
        isLoggedIn.value = true;
        currentUser.value = response.data!.user;
        isNewUser.value = response.data!.isNewUser;
        
        // Show appropriate message
        if (isNewUser.value) {
          showSuccessSnackbar(
            message: 'Welcome! Please complete your registration',
          );
        } else {
          showSuccessSnackbar(
            message: 'Welcome back!',
          );
        }
        
        return true;
      }
      
      // If we get here, something went wrong
      setError(response.message);
      showErrorSnackbar(message: response.message);
      return false;
    } catch (e) {
      setError('Failed to verify OTP: $e');
      showErrorSnackbar(message: 'Failed to verify OTP');
      return false;
    } finally {
      stopLoading();
    }
  }

  Future<bool> register({
    required String name,
    required String email,
    required String password,
    required String phone,
  }) async {
    startLoading();
    try {
      final response = await _authService.register(
        name: name,
        email: email,
        password: password,
        phone: phone,
      );
      
      if (response.success && response.data != null) {
        // Set controller state based on response
        isLoggedIn.value = true;
        currentUser.value = response.data!.user;
        isNewUser.value = false; // User just registered, so not new anymore
        
        // Show success message
        showSuccessSnackbar(message: 'Registration successful');
        
        return true;
      } else {
        setError(response.message);
        showErrorSnackbar(message: response.message);
        return false;
      }
    } catch (e) {
      setError('Failed to register: $e');
      showErrorSnackbar(message: 'Failed to register');
      return false;
    } finally {
      stopLoading();
    }
  }

  Future<bool> updateProfile({
    String? name,
    String? email,
    String? phone,
  }) async {
    startLoading();
    try {
      final response = await _authService.updateProfile(
        name: name,
        email: email,
        phone: phone,
      );

      if (response.success && response.data != null) {
        currentUser.value = response.data;
        showSuccessSnackbar(message: 'Profile updated successfully');
        return true;
      } else {
        setError(response.message);
        showErrorSnackbar(message: response.message);
        return false;
      }
    } catch (e) {
      setError('Failed to update profile: $e');
      showErrorSnackbar(message: 'Failed to update profile');
      return false;
    } finally {
      stopLoading();
    }
  }

  Future<bool> logout() async {
    startLoading();
    try {
      final response = await _authService.logout();
      if (response.success) {
        isLoggedIn.value = false;
        currentUser.value = null;
        showSuccessSnackbar(message: 'Logged out successfully');
        return true;
      } else {
        setError(response.message);
        showErrorSnackbar(message: response.message);
        return false;
      }
    } catch (e) {
      setError('Failed to logout: $e');
      showErrorSnackbar(message: 'Failed to logout');
      return false;
    } finally {
      stopLoading();
    }
  }
}
