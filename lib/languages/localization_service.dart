import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'en_us.dart';
import 'fr_fr.dart';
import 'ko_kr.dart';

class LocalizationService extends Translations {
  static const locale = Locale('en', 'US');
  static const fallbackLocale = Locale('en', 'US');

  static final langs = [
    'English',
    'Français',
    '한국어',
  ];

  static final locales = [
    const Locale('en', 'US'),
    const Locale('fr', 'FR'),
    const Locale('ko', 'KR'),
  ];

  @override
  Map<String, Map<String, String>> get keys => {
        'en_US': enUS,
        'fr_FR': frFR,
        'ko_KR': koKR,
      };

  void changeLocale(String lang) {
    final locale = _getLocaleFromLanguage(lang);
    if (locale != null) {
      Get.updateLocale(locale);
    }
  }

  Locale? _getLocaleFromLanguage(String lang) {
    for (int i = 0; i < langs.length; i++) {
      if (lang == langs[i]) return locales[i];
    }
    return Get.locale;
  }
}
