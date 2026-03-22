import 'dart:async';
import 'package:get/get.dart';

import '../../../core/utils/base_controller.dart';
import 'auth_controller.dart';

class OtpController extends BaseController {
  final AuthController _authController;
  
  final RxString phoneNumber = ''.obs;
  final RxInt otpLength = 6.obs;
  final RxInt resendTime = 0.obs;
  final RxBool canResend = false.obs;
  
  Timer? _resendTimer;

  OtpController({required AuthController authController}) 
      : _authController = authController;

  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onClose() {
    _resendTimer?.cancel();
    super.onClose();
  }

  void setPhoneNumber(String phone) {
    phoneNumber.value = phone;
  }

  Future<bool> sendOtp() async {
    if (phoneNumber.value.isEmpty) {
      showErrorSnackbar(message: 'Please enter a phone number');
      return false;
    }

    final result = await _authController.sendOtp(phoneNumber.value);
    if (result) {
      startResendTimer();
      return true;
    }
    return false;
  }

  Future<bool> verifyOtp(String otp) async {
    if (otp.length != otpLength.value) {
      showErrorSnackbar(message: 'Please enter a valid OTP');
      return false;
    }

    return await _authController.verifyOtp(phoneNumber.value, otp);
  }

  void startResendTimer() {
    resendTime.value = 60; // 60 seconds cooldown
    canResend.value = false;
    
    _resendTimer?.cancel();
    _resendTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (resendTime.value > 0) {
        resendTime.value--;
      } else {
        canResend.value = true;
        timer.cancel();
      }
    });
  }

  Future<bool> resendOtp() async {
    if (!canResend.value) {
      showErrorSnackbar(
        message: 'Please wait ${resendTime.value} seconds before resending OTP',
      );
      return false;
    }

    return await sendOtp();
  }
}
