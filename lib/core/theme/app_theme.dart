import 'package:flutter/material.dart';
import '../constants/colors.dart';

class AppTheme {
  // 🌞 LIGHT THEME
  static ThemeData light = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    fontFamily: 'Roboto',

    scaffoldBackgroundColor: AppColors.lightBackground,

    // ✅ AppBar
    appBarTheme: const AppBarTheme(
      elevation: 0,
      backgroundColor: Colors.transparent,
      foregroundColor: Colors.black,
    ),

    // ✅ Card
    cardTheme: CardThemeData(
      color: AppColors.lightCard,
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
    ),

    // ✅ TEXT THEME (🔥 FULL SYSTEM)
    textTheme: const TextTheme(
      // 🔥 HEADINGS
      headlineLarge: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: AppColors.lightText,
      ),
      headlineMedium: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: AppColors.lightText,
      ),

      // 🧩 SUB HEADING
      titleMedium: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: AppColors.lightText,
      ),

      // 📄 BODY
      bodyLarge: TextStyle(
        fontSize: 14,
        color: AppColors.lightText,
      ),
      bodyMedium: TextStyle(
        fontSize: 13,
        color: AppColors.lightText,
      ),

      // 🧾 SMALL TEXT
      bodySmall: TextStyle(
        fontSize: 12,
        color: Colors.grey,
      ),
    ),

    // ✅ Colors
    colorScheme: ColorScheme.light(
      primary: AppColors.lightPrimary,
      secondary: AppColors.lightAccent,
    ),
  );

  // 🌙 DARK THEME
  static ThemeData dark = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    fontFamily: 'Roboto',

    // 🎯 SCREEN BACKGROUND
    scaffoldBackgroundColor: Colors.black,

    // 🧭 APP BAR
    appBarTheme: const AppBarTheme(
      elevation: 0,
      backgroundColor: Colors.transparent,
      foregroundColor: Colors.white,
    ),

    // 🎯 CARD
    cardTheme: CardThemeData(
      color: const Color(0xFF1E1E1E),
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
    ),

    // ✅ TEXT THEME (🔥 FULL SYSTEM)
    textTheme: const TextTheme(
      // 🔥 HEADINGS
      headlineLarge: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
      headlineMedium: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: Colors.white,
      ),

      // 🧩 SUB HEADING
      titleMedium: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: Color(0xFFE0E0E0),
      ),

      // 📄 BODY
      bodyLarge: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: Colors.white,
      ),
      bodyMedium: TextStyle(
        fontSize: 13,
        color: Color(0xFFB0B0B0),
      ),

      // 🧾 SMALL TEXT
      bodySmall: TextStyle(
        fontSize: 12,
        color: Color(0xFF808080),
      ),
    ),

    // 🎨 COLORS
    colorScheme: const ColorScheme.dark(
      primary: Color(0xFF00E5A8),
      secondary: Color(0xFF00E5A8),
      surface: Color(0xFF1E1E1E),
    ),
  );
}
