import 'package:get/get.dart';

import '../../../core/utils/base_controller.dart';
import '../../../data/models/user_model.dart';
import '../../../services/auth_service.dart';

class ProfileController extends BaseController {
  final AuthService _authService;

  final Rx<User?> user = Rx<User?>(null);

  ProfileController({required AuthService authService}) : _authService = authService;

  @override
  void onInit() {
    super.onInit();
    fetchProfile();
  }

  Future<void> fetchProfile() async {
    startLoading();
    try {
      final response = await _authService.getProfile();
      if (response.success && response.data != null) {
        user.value = response.data;
      } else {
        setError(response.message);
        showErrorSnackbar(message: response.message);
      }
    } catch (e) {
      setError('Failed to fetch profile: $e');
      showErrorSnackbar(message: 'Failed to fetch profile');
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
        user.value = response.data;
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
