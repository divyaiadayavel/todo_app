import 'package:hive_flutter/hive_flutter.dart';

class HiveService {
  static const String settingsBox = 'settings';

  static Future<void> init() async {
    await Hive.initFlutter();

    await Hive.openBox('tasks'); // ✅ existing
    await Hive.openBox(settingsBox); // ✅ settings (language, theme, etc.)
  }

  /// 🌍 SAVE LANGUAGE
  static void saveLanguage(String code) {
    final box = Hive.box(settingsBox);
    box.put('language', code);
  }

  /// 🌍 GET LANGUAGE
  static String? getLanguage() {
    final box = Hive.box(settingsBox);
    return box.get('language');
  }

  /// 🌍 SAVE TRANSLATION CACHE
  static void saveTranslation(String key, String value) {
    final box = Hive.box(settingsBox);
    box.put('tr_$key', value);
  }

  /// 🌍 GET TRANSLATION CACHE
  static String? getTranslation(String key) {
    final box = Hive.box(settingsBox);
    return box.get('tr_$key');
  }
}
