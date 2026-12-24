import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:multi_store/routes/routes.dart';
import 'package:multi_store/utils/app_snackbar.dart';

class LoginController extends GetxController {
  final emailController = TextEditingController(text: 'oliver.bennett@example.co.uk');
  final passwordController = TextEditingController(text: 'password123');
  
  RxBool rememberMe = true.obs;
  RxBool showEmailSuggestions = false.obs;
  RxBool isShopkeeperMode = false.obs; // false = Customer mode, true = Shopkeeper mode

  final List<Map<String, String>> savedAccounts = [
    {'email': 'oliver.bennett@example.co.uk', 'password': 'password123', 'role': 'Customer'},
    {'email': 'shopkeeper@ukstore.com', 'password': 'password123', 'role': 'Shopkeeper'},
  ];

  @override
  void onInit() {
    super.onInit();
    emailController.addListener(() {
      if (emailController.text.isEmpty) {
        showEmailSuggestions.value = true;
      } else {
        showEmailSuggestions.value = false;
      }
    });
  }

  void onEmailFocusChange(bool hasFocus) {
    if (hasFocus && emailController.text.isEmpty) {
      showEmailSuggestions.value = true;
    } else if (!hasFocus) {
      Future.delayed(const Duration(milliseconds: 200), () {
        showEmailSuggestions.value = false;
      });
    }
  }

  void selectAccount(Map<String, String> account) {
    emailController.text = account['email']!;
    passwordController.text = account['password']!;
    rememberMe.value = true;
    showEmailSuggestions.value = false;
    if (account['role'] == 'Shopkeeper') {
      isShopkeeperMode.value = true;
    } else {
      isShopkeeperMode.value = false;
    }
    AppSnackbar.showSuccess('Account Selected', 'Auto-filled credentials for ${account['role']}');
  }

  void toggleMode() {
    isShopkeeperMode.value = !isShopkeeperMode.value;
    if (isShopkeeperMode.value) {
      emailController.text = 'shopkeeper@ukstore.com';
    } else {
      emailController.text = 'oliver.bennett@example.co.uk';
    }
  }

  void login() {
    if (emailController.text.isEmpty || passwordController.text.isEmpty) {
      AppSnackbar.showError('Error', 'Please enter email and password');
      return;
    }

    if (isShopkeeperMode.value) {
      AppSnackbar.showSuccess('Welcome Shopkeeper!', 'Store access granted');
      Get.offAllNamed(Routes.shopkeeperDashboard);
    } else {
      AppSnackbar.showSuccess('Welcome Customer!', 'Logged in successfully');
      Get.offAllNamed(Routes.home);
    }
  }

  void goToRegister() {
    Get.toNamed(Routes.register);
  }

  void forgotPassword() {
    Get.toNamed(Routes.forgotPassword);
  }
}
