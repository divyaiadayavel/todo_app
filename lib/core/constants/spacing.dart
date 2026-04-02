import 'package:flutter/material.dart';

class AppSpacing {
  static const double sm = 8;
  static const double md = 16;
  static const double lg = 24;

  // ✅ ADD THIS
  static const EdgeInsets cardPadding = EdgeInsets.all(md);

  static const EdgeInsets screenPadding = EdgeInsets.all(md);

  static const SizedBox hSmall = SizedBox(height: sm);
  static const SizedBox hMedium = SizedBox(height: md);
  static const SizedBox hLarge = SizedBox(height: lg);

  static const SizedBox wSmall = SizedBox(width: sm);
  static const SizedBox wMedium = SizedBox(width: md);
}
