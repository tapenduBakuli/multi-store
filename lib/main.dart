import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'languages/localization_service.dart';
import 'routes/app_pages.dart';
import 'routes/routes.dart';
import 'utils/theme/app_theme.dart';
import 'device_manager/screen_constants.dart';

void main() {
  runApp(const MultiStoreApp());
}

class MultiStoreApp extends StatelessWidget {
  const MultiStoreApp({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        ScreenConstants.init(context);
        return GetMaterialApp(
          title: 'Multi-Store Convenience UK',
          debugShowCheckedModeBanner: false,
          translations: LocalizationService(),
          locale: LocalizationService.locale,
          fallbackLocale: LocalizationService.fallbackLocale,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: ThemeMode.system,
          initialRoute: Routes.splash,
          getPages: AppPages.pages,
        );
      },
    );
  }
}
