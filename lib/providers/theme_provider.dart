import 'package:flutter/material.dart';

class ThemeProvider extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.system;

  ThemeMode get themeMode => _themeMode;

  String get themeName {
    switch (_themeMode) {
      case ThemeMode.light: return 'Light';
      case ThemeMode.dark: return 'Dark';
      default: return 'System default';
    }
  }

  void setTheme(String value) {
    switch (value) {
      case 'Light': _themeMode = ThemeMode.light; break;
      case 'Dark': _themeMode = ThemeMode.dark; break;
      default: _themeMode = ThemeMode.system;
    }
    notifyListeners();
  }
}