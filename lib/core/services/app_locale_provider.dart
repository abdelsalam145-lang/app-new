import 'package:shared_preferences/shared_preferences.dart';

// SharedPreferences key defined by LocalizationLocalDataSourceImpl.
const _kCachedLanguageCodeKey = 'CACHED_LANGUAGE_CODE';

/// Lightweight locale accessor that works in any Dart context, including the
/// FCM background isolate where BuildContext and GetIt are unavailable.
///
/// bootstrap.dart loads it once at startup; the FCM background handler calls
/// load() independently to read SharedPreferences in its own isolate.
class AppLocaleProvider {
  AppLocaleProvider._();

  // Default to 'ar' — this is a Saudi-market app.
  static String _code = 'ar';

  static String get code => _code;
  static void set(String code) => _code = _normalize(code);

  /// Reads the saved language from SharedPreferences and caches it.
  /// Safe to call from both the main isolate and the FCM background isolate.
  static Future<String> load() async {
    final prefs = await SharedPreferences.getInstance();
    _code = _normalize(prefs.getString(_kCachedLanguageCodeKey));
    return _code;
  }

  static String _normalize(String? code) {
    final raw = (code ?? '').trim();
    if (raw.isEmpty) return 'ar';

    final normalized = raw.replaceAll('-', '_').split('_').first.toLowerCase();

    if (normalized == 'en') return 'en';
    if (normalized == 'ar') return 'ar';
    return normalized;
  }
}
