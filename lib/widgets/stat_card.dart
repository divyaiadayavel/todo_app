import 'package:flutter/material.dart';

class StatCard extends StatelessWidget {
  final String title;
  final String value;

  const StatCard({
    super.key,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Expanded(
      child: Card(
        elevation: 3,
        color: theme.cardColor, // ✅ THEME
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            children: [
              Text(
                value,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: theme.textTheme.bodyLarge?.color, // ✅
                ),
              ),
              Text(
                title,
                style: TextStyle(
                  color: theme.textTheme.bodyMedium?.color
                      ?.withOpacity(0.6), // ✅
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}