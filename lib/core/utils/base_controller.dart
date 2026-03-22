import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BaseController extends GetxController {
  final RxBool _isLoading = false.obs;
  final RxString _errorMessage = ''.obs;

  bool get isLoading => _isLoading.value;
  String get errorMessage => _errorMessage.value;

  void startLoading() {
    _isLoading.value = true;
    _errorMessage.value = '';
  }

  void stopLoading() {
    _isLoading.value = false;
  }

  void setError(String message) {
    _errorMessage.value = message;
    _isLoading.value = false;
  }

  void clearError() {
    _errorMessage.value = '';
  }

  void showSnackbar({
    required String title,
    required String message,
    SnackPosition position = SnackPosition.BOTTOM,
    Color backgroundColor = Colors.black87,
    Duration duration = const Duration(seconds: 3),
  }) {
    Get.snackbar(
      title,
      message,
      snackPosition: position,
      backgroundColor: backgroundColor,
      colorText: Colors.white,
      duration: duration,
    );
  }

  void showErrorSnackbar({
    String title = 'Error',
    required String message,
    SnackPosition position = SnackPosition.BOTTOM,
    Duration duration = const Duration(seconds: 3),
  }) {
    Get.snackbar(
      title,
      message,
      snackPosition: position,
      backgroundColor: Colors.red,
      colorText: Colors.white,
      duration: duration,
    );
  }

  void showSuccessSnackbar({
    String title = 'Success',
    required String message,
    SnackPosition position = SnackPosition.BOTTOM,
    Duration duration = const Duration(seconds: 3),
  }) {
    Get.snackbar(
      title,
      message,
      snackPosition: position,
      backgroundColor: Colors.green,
      colorText: Colors.white,
      duration: duration,
    );
  }
}
