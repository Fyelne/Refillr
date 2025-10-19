import 'package:flutter/material.dart';

class AppTheme {
  // Atom One Light Theme Colors
  static const Color _lightBackground = Color(0xFFFAFAFA);
  static const Color _lightPrimary = Color(0xFF0184BC);
  static const Color _lightSecondary = Color(0xFF4078F2);
  static const Color _lightText = Color(0xFF383A42);

  // Chocolate Strawberry Dark Theme Colors
  static const Color _darkBackground = Color(0xFF1A1A1A);
  static const Color _darkPrimary = Color.fromARGB(255, 225, 137, 78);
  static const Color _darkSecondary = Color.fromARGB(255, 204, 134, 68);
  static const Color _darkText = Color(0xFFEEFFFF);

  static ThemeData lightTheme = ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: _lightPrimary,
      brightness: Brightness.light,
      primary: _lightPrimary,
      secondary: _lightSecondary,
      surface: _lightBackground,
    ),
    scaffoldBackgroundColor: _lightBackground,
    appBarTheme: AppBarTheme(
      backgroundColor: _lightBackground,
      foregroundColor: _lightText,
      elevation: 0,
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: _lightBackground,
      selectedItemColor: _lightPrimary,
      unselectedItemColor: Colors.grey,
      showUnselectedLabels: true,
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: _lightPrimary,
      foregroundColor: Colors.white,
    ),
    textTheme: TextTheme(
      bodyLarge: TextStyle(color: _lightText),
      bodyMedium: TextStyle(color: _lightText.withValues(alpha: 0.7)),
      titleLarge: TextStyle(color: _lightPrimary, fontWeight: FontWeight.bold),
    ),
    useMaterial3: true,
  );

  static ThemeData darkTheme = ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: _darkPrimary,
      brightness: Brightness.dark,
      primary: _darkPrimary,
      secondary: _darkSecondary,
      surface: _darkBackground,
    ),
    scaffoldBackgroundColor: _darkBackground,
    appBarTheme: AppBarTheme(
      backgroundColor: _darkBackground,
      foregroundColor: _darkText,
      elevation: 0,
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: _darkBackground,
      selectedItemColor: _darkSecondary,
      unselectedItemColor: Colors.grey,
      showUnselectedLabels: true,
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: _darkSecondary,
      foregroundColor: _darkBackground,
    ),
    textTheme: TextTheme(
      bodyLarge: TextStyle(color: _darkText),
      bodyMedium: TextStyle(color: _darkText.withValues(alpha: 0.7)),
      titleLarge: TextStyle(color: _darkSecondary, fontWeight: FontWeight.bold),
    ),
    useMaterial3: true,
  );
}
