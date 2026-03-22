import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pinput/pinput.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/custom_button.dart';
import '../../../core/widgets/loading_indicator.dart';
import '../../../routes/app_pages.dart';
import '../controllers/auth_controller.dart';
import '../controllers/otp_controller.dart';

class OtpVerificationScreen extends StatefulWidget {
  const OtpVerificationScreen({Key? key}) : super(key: key);

  @override
  State<OtpVerificationScreen> createState() => _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends State<OtpVerificationScreen> {
  final _otpController = Get.find<OtpController>();
  final _authController = Get.find<AuthController>();
  
  final _pinController = TextEditingController();
  final _focusNode = FocusNode();
  
  String _otp = '';

  @override
  void dispose() {
    _pinController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  Future<void> _verifyOtp() async {
    if (_otp.length == 6) {
      final result = await _otpController.verifyOtp(_otp);
      if (result) {
        // Force a small delay to ensure state is updated
        await Future.delayed(const Duration(milliseconds: 500));
        
        // Check if user is new and navigate accordingly
        if (_authController.isNewUser.value == true) {
          // New user - navigate to registration to complete profile
          Get.offAllNamed(Routes.REGISTER);
        } else {
          // Existing user - navigate to home
          Get.offAllNamed(Routes.HOME);
        }
      }
    } else {
      Get.snackbar(
        'Error',
        'Please enter a valid 6-digit OTP',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  Future<void> _resendOtp() async {
    await _otpController.resendOtp();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('OTP Verification'),
      ),
      body: Obx(() {
        return LoadingOverlay(
          isLoading: _authController.isLoading || _otpController.isLoading,
          child: SafeArea(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: 20),
                    _buildHeader(),
                    const SizedBox(height: 40),
                    _buildOtpInput(),
                    const SizedBox(height: 24),
                    _buildVerifyButton(),
                    const SizedBox(height: 24),
                    _buildResendOtp(),
                  ],
                ),
              ),
            ),
          ),
        );
      }),
    );
  }

  Widget _buildHeader() {
    return Column(
      children: [
        Text(
          'Verification Code',
          style: Theme.of(context).textTheme.displaySmall,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 12),
        Obx(() {
          return Text(
            'We have sent the verification code to\n+91 ${_otpController.phoneNumber}',
            style: Theme.of(context).textTheme.bodyLarge,
            textAlign: TextAlign.center,
          );
        }),
      ],
    );
  }

  Widget _buildOtpInput() {
    final defaultPinTheme = PinTheme(
      width: 56,
      height: 60,
      textStyle: const TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.w600,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppTheme.dividerColor),
      ),
    );

    final focusedPinTheme = defaultPinTheme.copyWith(
      decoration: defaultPinTheme.decoration!.copyWith(
        border: Border.all(color: AppTheme.primaryColor, width: 2),
      ),
    );

    final submittedPinTheme = defaultPinTheme.copyWith(
      decoration: defaultPinTheme.decoration!.copyWith(
        border: Border.all(color: AppTheme.primaryColor),
      ),
    );

    return Pinput(
      length: 6,
      controller: _pinController,
      focusNode: _focusNode,
      defaultPinTheme: defaultPinTheme,
      focusedPinTheme: focusedPinTheme,
      submittedPinTheme: submittedPinTheme,
      pinputAutovalidateMode: PinputAutovalidateMode.onSubmit,
      showCursor: true,
      onChanged: (pin) => _otp = pin,
      onCompleted: (pin) => _otp = pin,
    );
  }

  Widget _buildVerifyButton() {
    return CustomButton(
      text: 'Verify',
      onPressed: () => _verifyOtp(),
      type: ButtonType.primary,
    );
  }

  Widget _buildResendOtp() {
    return Obx(() {
      if (_otpController.canResend.value) {
        return Center(
          child: TextButton(
            onPressed: _resendOtp,
            child: const Text(
              'Resend OTP',
              style: TextStyle(
                color: AppTheme.primaryColor,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        );
      } else {
        return Center(
          child: RichText(
            text: TextSpan(
              text: 'Resend OTP in ',
              style: Theme.of(context).textTheme.bodyMedium,
              children: [
                TextSpan(
                  text: '${_otpController.resendTime.value}s',
                  style: const TextStyle(
                    color: AppTheme.primaryColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        );
      }
    });
  }
}
