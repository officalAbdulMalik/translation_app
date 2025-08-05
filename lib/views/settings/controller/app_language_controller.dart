import 'dart:ui';

import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart'
    show SharedPreferences;

class AppLanguageController extends GetxController {
  // Default locale
  final _locale = Rx<Locale>(const Locale('en'));
  // Fetch the current locale from SharedPreferences
  Future<void> fetchLocale() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      String? languageCode = prefs.getString('language_code');

      if (languageCode != null) {
        _locale.value = Locale(languageCode);
      }
    } catch (e) {
      // Handle any errors, e.g., logging
      _locale.value = const Locale('en');
    }
  }

  // Change the application language
  Future<void> changeLanguage(Locale locale) async {
    try {
      final prefs = await SharedPreferences.getInstance();

      if (_locale.value == locale) {
        return; // No change if the selected locale is already set
      }

      // Supported languages map
      final supportedLanguages = {
        'en': 'English',
        'no': 'Norwegian',
      };

      if (supportedLanguages.containsKey(locale.languageCode)) {
        _locale.value = locale;
        await prefs.setString('language_code', locale.languageCode);
      } else {
        _locale.value = const Locale('en');
        await prefs.setString('language_code', 'en');
      }
    } catch (e) {
      // Handle any errors, e.g., logging
      _locale.value = const Locale('en');
    }
  }

  // Get the current language name
  String getCurrentLanguageName(Map<String, String> languageNames) {
    return languageNames[_locale.value.languageCode] ??
        _locale.value.languageCode;
  }

  // Getter for the locale
  Locale get locale => _locale.value;
}
