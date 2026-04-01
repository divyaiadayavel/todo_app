import 'package:flutter/material.dart';

class AppColors {
  // 🌞 LIGHT THEME (soft UI)
  static const lightPrimary = Color(0xFF6C63FF); // purple
  static const lightBackground = Color(0xFFF5F7FD);
  static const lightCard = Colors.white;

  static const lightText = Color(0xFF1F2937);
  static const lightSubText = Color(0xFF6B7280);

  static const lightAccent = Color(0xFF00C9A7); // soft teal

  // 🌙 DARK THEME (CLEAN BLACK + GREY UI)
  static const darkPrimary = Color(0xFF00E5A8); // keep neon (optional)

  static const darkBackground = Colors.black; // ✅ pure black

  static const darkCard = Color(0xFF1E1E1E); // ✅ dark grey (visible on black)

  static const darkText = Colors.white; // ✅ main text

  static const darkSubText = Color(0xFFB0B0B0); // ✅ soft grey text

  static const darkAccent = Color(0xFF00E5A8); // accent (buttons/icons)

  // 🎯 PRIORITY COLORS
  static const high = Color(0xFFFF5A5F);
  static const medium = Color(0xFFFFA726);
  static const low = Color(0xFF4CAF50);
}
