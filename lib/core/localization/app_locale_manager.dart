import 'package:flutter/material.dart';

class AppLocaleManager {
  static const List<Locale> supportedLocales = [
    Locale('en', ''),
    Locale('ar', ''),
  ];

  static const Locale fallbackLocale = Locale('en', '');

  static String getLocaleName(Locale locale) {
    if (locale.languageCode == 'ar') return 'العربية';
    return 'English';
  }

  static Locale parseLocale(String localeString) {
    final parts = localeString.split('_');
    if (parts.length == 2) {
      return Locale(parts[0], parts[1]);
    }
    return Locale(parts[0]);
  }

  static String localeToString(Locale locale) {
    if (locale.countryCode != null && locale.countryCode!.isNotEmpty) {
      return '${locale.languageCode}_${locale.countryCode}';
    }
    return locale.languageCode;
  }
}
