import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

class SettingsProvider extends ChangeNotifier {
  final Box box = Hive.box('settings');

  bool _isDark = false;

  bool get isDark => _isDark;

  SettingsProvider() {
    _loadTheme();
  }

  // 🔄 Load saved theme
  void _loadTheme() {
    _isDark = box.get('darkMode', defaultValue: false);
    notifyListeners();
  }

  // 🔁 Toggle theme
  void toggleTheme() {
    _isDark = !_isDark;
    box.put('darkMode', _isDark);
    notifyListeners();
  }
}
