import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/settings_controller.dart';
import 'package:multi_store/languages/localization_service.dart';
import 'package:multi_store/utils/text_utils/text_utils.dart';

class SettingsView extends GetView<SettingsController> {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('settings'.tr)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('Appearance', style: TextUtils.heading2(context)),
          const SizedBox(height: 8),
          Obx(() => SwitchListTile(
                title: Text(controller.isDarkMode.value ? 'dark_mode'.tr : 'light_mode'.tr),
                value: controller.isDarkMode.value,
                onChanged: controller.toggleTheme,
                secondary: Icon(controller.isDarkMode.value ? Icons.dark_mode : Icons.light_mode),
              )),
          const Divider(height: 32),
          Text('Language & Localization', style: TextUtils.heading2(context)),
          const SizedBox(height: 8),
          ...LocalizationService.langs.map((lang) => Obx(() => RadioListTile<String>(
                title: Text(lang),
                value: lang,
                groupValue: controller.currentLang.value,
                onChanged: (val) => controller.changeLanguage(val!),
              ))),
        ],
      ),
    );
  }
}
