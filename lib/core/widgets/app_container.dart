import 'package:flutter/material.dart';
import '../constants/spacing.dart';

class AppContainer extends StatelessWidget {
  final Widget child;

  const AppContainer({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: AppSpacing.cardPadding,
      margin: EdgeInsets.only(bottom: AppSpacing.md),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor, // 🔥 better than hardcoded white
        borderRadius: BorderRadius.circular(16),
      ),
      child: child,
    );
  }
}
