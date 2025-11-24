import 'package:get/get.dart';
import 'package:flutter/material.dart';
import '../routes/app_routes.dart';

class LoginController extends GetxController {
  final mobileController = TextEditingController();
  final otpController = TextEditingController();

  final isOtpEnabled = false.obs;
  final isOtpSending = false.obs;
  final isLoggingIn = false.obs;

  final mockOtp = '1234';

  void sendOtp() async {
    if (mobileController.text.trim().length != 10) {
      Get.snackbar('Error', 'Enter a valid 10-digit mobile number');
      return;
    }
    isOtpSending.value = true;
    await Future.delayed(const Duration(seconds: 1));
    isOtpSending.value = false;
    isOtpEnabled.value = true;
    Get.snackbar('OTP sent', 'Mock OTP: $mockOtp');
  }

  void login() async {
    if (!isOtpEnabled.value) return;
    if (otpController.text.trim() != mockOtp) {
      Get.snackbar('Error', 'Invalid OTP');
      return;
    }
    isLoggingIn.value = true;
    await Future.delayed(const Duration(seconds: 1));
    isLoggingIn.value = false;
    Get.offAllNamed(AppRoutes.dashboard);
  }
}
