import 'package:flutter/material.dart';
import 'package:flutter_settings_screens/flutter_settings_screens.dart';
import 'package:stall_inventory/core/utils/color_utils.dart';
import 'app_theme.dart';

class ThemeProvider extends ChangeNotifier {
  // Keys
  static const String keyDarkMode = 'key-dark-mode';
  static const String keyPrimaryColor = 'key-primary-color';
  static const String keyAccentColor = 'key-accent-color';
  static const String keyTagColor = 'key-tag-color';

  bool _isDarkMode = true;
  Color _primaryColor = const Color(0xFF0184BC);
  Color _accentColor = const Color(0xFF4078F2);

  ThemeProvider() {
    _loadSettings();
  }

  // Getters
  bool get isDarkMode => _isDarkMode;
  Color get primaryColor => _primaryColor;
  Color get accentColor => _accentColor;

  // Setters
  set isDarkMode(bool value) {
    _isDarkMode = value;
    notifyListeners();
  }

  set primaryColor(Color color) {
    _primaryColor = color;
    notifyListeners();
  }

  set accentColor(Color color) {
    _accentColor = color;
    notifyListeners();
  }

  void updateSettings() {
    Settings.setValue(keyDarkMode, _isDarkMode);
    Settings.setValue(keyPrimaryColor, ColorUtils.colorToString(_primaryColor));
    Settings.setValue(keyAccentColor, ColorUtils.colorToString(_accentColor));
  }

  ThemeData get theme {
    final baseTheme = _isDarkMode ? AppTheme.darkTheme : AppTheme.lightTheme;
    return baseTheme.copyWith(
      colorScheme: baseTheme.colorScheme.copyWith(
        primary: _primaryColor,
        secondary: _accentColor,
      ),
      floatingActionButtonTheme: baseTheme.floatingActionButtonTheme.copyWith(
        backgroundColor: _primaryColor,
      ),
      bottomNavigationBarTheme: baseTheme.bottomNavigationBarTheme.copyWith(
        selectedItemColor: _primaryColor,
      ),
      textTheme: baseTheme.textTheme.apply(
        bodyColor: baseTheme.textTheme.bodyLarge?.color,
        displayColor: baseTheme.textTheme.bodyLarge?.color,
      ),
    );
  }

  void _loadSettings() {
    // color from string "#ff03a9f4"
    _isDarkMode = Settings.getValue<bool>(keyDarkMode) ?? true;
    _primaryColor =
        ColorUtils.colorFromString(
          Settings.getValue<String>(keyPrimaryColor),
        ) ??
        Color(0xFF0184BC);
    _accentColor =
        ColorUtils.colorFromString(Settings.getValue<String>(keyAccentColor)) ??
        Color(0xFF4078F2);
  }
}
