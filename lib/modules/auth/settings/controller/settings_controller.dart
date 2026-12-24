import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:multi_store/languages/localization_service.dart';

class SettingsController extends GetxController {
  RxBool isDarkMode = Get.isDarkMode.obs;
  RxString currentLang = 'English'.obs;

  void toggleTheme(bool val) {
    isDarkMode.value = val;
    Get.changeThemeMode(val ? ThemeMode.dark : ThemeMode.light);
  }

  void changeLanguage(String lang) {
    currentLang.value = lang;
    LocalizationService().changeLocale(lang);
  }
}
