import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:multi_store/routes/routes.dart';
import 'package:multi_store/utils/app_snackbar.dart';

class ForgotPasswordController extends GetxController {
  RxBool isEmailTab = true.obs; // true = Email, false = UK Mobile
  final inputController = TextEditingController(text: 'oliver.bennett@example.co.uk');

  void switchTab(bool email) {
    isEmailTab.value = email;
    inputController.text = email ? 'oliver.bennett@example.co.uk' : '7700900123';
  }

  void sendOtp() {
    if (inputController.text.trim().isEmpty) {
      AppSnackbar.showError('Error', 'Please enter your ${isEmailTab.value ? 'email address' : 'mobile number'}');
      return;
    }
    AppSnackbar.showSuccess('OTP Sent', '4-digit verification code sent to ${inputController.text.trim()}');
    Get.toNamed(Routes.otpVerification, arguments: {
      'destination': inputController.text.trim(),
      'flow': 'forgot_password',
    });
  }

  void goBack() {
    Get.back();
  }
}
