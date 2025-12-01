import 'package:flutter/material.dart';

class AppSetteingProvider extends ChangeNotifier {
  ThemeMode currentThemeMode = ThemeMode.light;
  String currentLocale = "en";
  getThemeMode(ThemeMode mode) {
    currentThemeMode = mode;
    notifyListeners();
  }

  getAppLocal(String locale) {
    currentLocale = locale;
    notifyListeners();
  }

  void toggleTheme() {
    if (currentThemeMode == ThemeMode.light) {
      currentThemeMode = ThemeMode.dark;
    } else {
      currentThemeMode = ThemeMode.light;
    }
    notifyListeners();
  }

  void toggleTLocal() {
    if (currentLocale == 'en') {
      currentLocale = 'ar';
    } else {
      currentLocale = 'en';
    }
    notifyListeners();
  }
}
