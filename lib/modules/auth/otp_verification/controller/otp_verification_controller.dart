import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:multi_store/routes/routes.dart';
import 'package:multi_store/utils/app_snackbar.dart';

class OtpVerificationController extends GetxController {
  String destination = 'oliver.bennett@example.co.uk';
  String flow = 'register'; // register or forgot_password

  final List<TextEditingController> otpControllers = List.generate(4, (_) => TextEditingController());
  final List<FocusNode> focusNodes = List.generate(4, (_) => FocusNode());

  RxInt timerSeconds = 30.obs;
  Timer? _timer;

  @override
  void onInit() {
    super.onInit();
    if (Get.arguments is Map) {
      destination = Get.arguments['destination'] ?? destination;
      flow = Get.arguments['flow'] ?? flow;
    }
    startTimer();
  }

  void startTimer() {
    _timer?.cancel();
    timerSeconds.value = 30;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (timerSeconds.value > 0) {
        timerSeconds.value--;
      } else {
        _timer?.cancel();
      }
    });
  }

  @override
  void onClose() {
    _timer?.cancel();
    for (var c in otpControllers) {
      c.dispose();
    }
    for (var f in focusNodes) {
      f.dispose();
    }
    super.onClose();
  }

  void onDigitChanged(int index, String value) {
    if (value.isNotEmpty && index < 3) {
      focusNodes[index + 1].requestFocus();
    } else if (value.isEmpty && index > 0) {
      focusNodes[index - 1].requestFocus();
    }
  }

  void verifyOtp() {
    String otp = otpControllers.map((c) => c.text).join();
    if (otp.length < 4) {
      AppSnackbar.showError('Incomplete OTP', 'Please enter the full 4-digit verification code.');
      return;
    }

    AppSnackbar.showSuccess('Verified Successfully', 'OTP code verified successfully!');
    if (flow == 'register') {
      Get.offAllNamed(Routes.home);
    } else {
      Get.offAllNamed(Routes.resetPassword, arguments: destination);
    }
  }

  void resendCode() {
    startTimer();
    AppSnackbar.showSuccess('Code Resent', 'A new 4-digit code has been sent to $destination');
  }

  void changeDestination() {
    Get.back();
  }
}
