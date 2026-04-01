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

    // ✅ Text
    textTheme: const TextTheme(
      bodyMedium: TextStyle(color: AppColors.lightText),
      bodyLarge: TextStyle(color: AppColors.lightText),
    ),

    // ✅ Colors
    colorScheme: ColorScheme.light(
      primary: AppColors.lightPrimary,
      secondary: AppColors.lightAccent,
    ),
  );

  static ThemeData dark = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    fontFamily: 'Roboto',

    // 🎯 SCREEN BACKGROUND (BLACK)
    scaffoldBackgroundColor: Colors.black,

    // 🧭 APP BAR
    appBarTheme: const AppBarTheme(
      elevation: 0,
      backgroundColor: Colors.transparent,
      foregroundColor: Colors.white,
    ),

    // 🎯 CARD (GREY BOXES)
    cardTheme: CardThemeData(
      color: const Color(0xFF1E1E1E), // ✅ grey card
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
    ),

    // 🔤 TEXT (WHITE)
    textTheme: const TextTheme(
      bodyLarge: TextStyle(
        color: Colors.white, // ✅ main text
        fontWeight: FontWeight.w600,
      ),
      bodyMedium: TextStyle(
        color: Color(0xFFB0B0B0), // ✅ light grey subtitle
      ),
    ),

    // 🎨 COLORS
    colorScheme: const ColorScheme.dark(
      primary: Color(0xFF00E5A8),
      secondary: Color(0xFF00E5A8),
      surface: Color(0xFF1E1E1E), // match card color
    ),
  );
}
