import 'package:flutter/material.dart';

/// Dark chocolate-brown theme with orange accents (buttons, prices).
class AppColors {
  static const background = Color(0xFF17100C);
  static const surface = Color(0xFF261A14);
  static const surfaceLight = Color(0xFF34241B);
  static const accent = Color(0xFFD97B3F);
  static const accentLight = Color(0xFFF2A065);
  static const textPrimary = Color(0xFFF7EEE5);
  static const textSecondary = Color(0xFFB09A8B);
  static const star = Color(0xFFFFC107);

  static const accentGradient = LinearGradient(
    colors: [accentLight, accent],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}

class AppTheme {
  static ThemeData get dark => ThemeData(
    brightness: Brightness.dark,
    useMaterial3: true,
    scaffoldBackgroundColor: AppColors.background,
    colorScheme: const ColorScheme.dark(
      primary: AppColors.accent,
      surface: AppColors.surface,
    ),
    snackBarTheme: SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      backgroundColor: AppColors.surfaceLight,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.accent,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    ),
  );
}
