import 'package:flutter/material.dart';

class AppColors {
  static const primary = Color(0xFFEF6C00); // deep orange
  static const secondary = Color(0xFF00BFA5); // teal accent
  static const background = Color(0xFFF6F7FB);
  static const surface = Colors.white;
  static const textPrimary = Color(0xFF0F1724);
  static const muted = Color(0xFF9AA6B2);
}

class AppTheme {
  static final ColorScheme _lightScheme = ColorScheme(
    brightness: Brightness.light,
    primary: AppColors.primary,
    onPrimary: Colors.white,
    secondary: AppColors.secondary,
    onSecondary: Colors.white,
    error: Colors.red.shade700,
    onError: Colors.white,
    // Use surface/onSurface instead of deprecated background/onBackground
    surface: AppColors.background,
    onSurface: AppColors.textPrimary,
  );

  static final ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    colorScheme: _lightScheme,
    scaffoldBackgroundColor: _lightScheme.background,
    primaryColor: _lightScheme.primary,
    appBarTheme: AppBarTheme(
      backgroundColor: _lightScheme.surface,
      elevation: 1,
      centerTitle: true,
      foregroundColor: _lightScheme.onSurface,
      iconTheme: IconThemeData(color: _lightScheme.primary),
      titleTextStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: _lightScheme.onSurface),
    ),
    cardColor: _lightScheme.surface,
    shadowColor: Colors.black12,
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: _lightScheme.primary,
        foregroundColor: _lightScheme.onPrimary,
        elevation: 3,
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        textStyle: const TextStyle(fontWeight: FontWeight.w600),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: _lightScheme.background,
      contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
      hintStyle: TextStyle(color: AppColors.muted),
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: _lightScheme.surface,
      selectedItemColor: _lightScheme.primary,
      unselectedItemColor: AppColors.muted,
      elevation: 8,
      showUnselectedLabels: false,
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: _lightScheme.primary,
      foregroundColor: _lightScheme.onPrimary,
      elevation: 6,
    ),
    textSelectionTheme: TextSelectionThemeData(cursorColor: _lightScheme.primary),
    splashFactory: InkRipple.splashFactory,
    visualDensity: VisualDensity.adaptivePlatformDensity,
  );
}
