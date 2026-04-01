import 'package:flutter/material.dart';
import '../services/hive_service.dart';

class LanguageProvider with ChangeNotifier {
  Locale _locale = const Locale('en');

  /// ✅ Allowed languages (IMPORTANT)
  final List<String> supportedLanguages = ['en', 'ta'];

  Locale get locale => _locale;

  String get languageCode => _locale.languageCode;

  /// 🔄 LOAD SAVED LANGUAGE (SAFE)
  void loadSavedLanguage() {
    final savedCode = HiveService.getLanguage();

    if (savedCode != null &&
        savedCode.isNotEmpty &&
        supportedLanguages.contains(savedCode)) {
      _locale = Locale(savedCode);
    } else {
      _locale = const Locale('en'); // ✅ fallback
    }

    notifyListeners();
  }

  /// 🌍 CHANGE LANGUAGE (SAFE)
  void changeLanguage(String code) {
    if (!supportedLanguages.contains(code)) return; // ❌ block invalid

    if (_locale.languageCode == code) return;

    _locale = Locale(code);

    // 💾 Save to Hive
    HiveService.saveLanguage(code);

    notifyListeners();
  }
}
