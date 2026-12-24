import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:multi_store/routes/routes.dart';
import 'package:multi_store/utils/app_snackbar.dart';

class ResetPasswordController extends GetxController {
  String destination = '';
  final newPasswordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    if (Get.arguments is String) {
      destination = Get.arguments;
    }
  }

  void updatePassword() {
    if (newPasswordController.text.isEmpty || confirmPasswordController.text.isEmpty) {
      AppSnackbar.showError('Error', 'Please enter and confirm your new password.');
      return;
    }
    if (newPasswordController.text != confirmPasswordController.text) {
      AppSnackbar.showError('Password Mismatch', 'New passwords do not match.');
      return;
    }

    AppSnackbar.showSuccess('Password Reset Success', 'Your password has been successfully reset. Please sign in with your new password.');
    Get.offAllNamed(Routes.login);
  }

  void goBack() {
    Get.back();
  }
}
