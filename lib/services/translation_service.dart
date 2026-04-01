import 'package:google_mlkit_translation/google_mlkit_translation.dart';

class TranslationService {
  static final TranslationService _instance = TranslationService._internal();
  factory TranslationService() => _instance;

  TranslationService._internal();

  final Map<String, OnDeviceTranslator> _translators = {};

  /// 🔄 Get translator
  OnDeviceTranslator _getTranslator(String source, String target) {
    final key = '$source-$target';

    if (_translators.containsKey(key)) {
      return _translators[key]!;
    }

    final translator = OnDeviceTranslator(
      sourceLanguage: TranslateLanguage.values.firstWhere(
        (e) => e.bcpCode == source,
      ),
      targetLanguage: TranslateLanguage.values.firstWhere(
        (e) => e.bcpCode == target,
      ),
    );

    _translators[key] = translator;
    return translator;
  }

  /// 🌍 Translate text
  Future<String> translate({
    required String text,
    required String from,
    required String to,
  }) async {
    if (text.trim().isEmpty) return text;

    try {
      final translator = _getTranslator(from, to);
      final result = await translator.translateText(text);
      return result;
    } catch (e) {
      return text; // fallback
    }
  }

  /// 🧹 Dispose all translators
  void dispose() {
    for (var t in _translators.values) {
      t.close();
    }
  }
}
