import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:multi_store/routes/routes.dart';
import 'package:multi_store/utils/app_snackbar.dart';

class LoginController extends GetxController {
  final emailController = TextEditingController(text: 'oliver.bennett@example.co.uk');
  final passwordController = TextEditingController(text: 'password123');
  
  // Role selector: 0 = Customer, 1 = Shopkeeper
  RxInt selectedRole = 0.obs;
  RxBool rememberMe = true.obs;
  RxBool showEmailSuggestions = false.obs;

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
    AppSnackbar.showSuccess('Account Selected', 'Auto-filled credentials for ${account['role']}');
  }

  void loginAsCustomer() {
    if (emailController.text.isEmpty || passwordController.text.isEmpty) {
      AppSnackbar.showError('Error', 'Please enter email and password');
      return;
    }
    AppSnackbar.showSuccess('Welcome Customer!', 'Logged in successfully');
    Get.offAllNamed(Routes.home);
  }

  void loginAsShopkeeper() {
    AppSnackbar.showSuccess('Welcome Shopkeeper!', 'Store access granted');
    Get.offAllNamed(Routes.shopkeeperDashboard);
  }

  void goToRegister() {
    Get.toNamed(Routes.register);
  }

  void forgotPassword() {
    Get.toNamed(Routes.forgotPassword);
  }
}
