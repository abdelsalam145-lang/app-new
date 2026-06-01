import 'package:shared_preferences/shared_preferences.dart';

abstract class LocalizationLocalDataSource {
  Future<bool> cacheLanguageCode(String languageCode);
  Future<String?> getCachedLanguageCode();
}

const String cachedLanguageCodeKey = 'CACHED_LANGUAGE_CODE';

class LocalizationLocalDataSourceImpl implements LocalizationLocalDataSource {
  final SharedPreferences sharedPreferences;

  LocalizationLocalDataSourceImpl({required this.sharedPreferences});

  @override
  Future<bool> cacheLanguageCode(String languageCode) {
    return sharedPreferences.setString(cachedLanguageCodeKey, languageCode);
  }

  @override
  Future<String?> getCachedLanguageCode() {
    return Future.value(sharedPreferences.getString(cachedLanguageCodeKey));
  }
}
