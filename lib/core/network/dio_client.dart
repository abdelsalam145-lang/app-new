import 'package:asemaa_elkoon/core/constants/api_endpoints.dart';
import 'package:dio/dio.dart';

class DioClient {
  DioClient._();

  static const String _defaultLanguageCode = 'ar';
  static const String _fallbackLanguageCode = 'en';

  static final Dio _dio = Dio(
    BaseOptions(
      baseUrl: ApiEndpoints.baseUrl,
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Accept-Language': _defaultLanguageCode,
        'locale': _defaultLanguageCode,
      },
    ),
  );

  static Dio get instance => _dio;

  static String get currentLanguageCode {
    final rawValue =
        _dio.options.headers['Accept-Language']?.toString().trim() ??
        _dio.options.headers['locale']?.toString().trim();
    return normalizeLanguageCode(rawValue);
  }

  static void setAuthToken(String token) {
    _dio.options.headers['Authorization'] = 'Bearer $token';
  }

  static void clearAuthToken() {
    _dio.options.headers.remove('Authorization');
  }

  static void setLanguage(String languageCode) {
    final normalized = normalizeLanguageCode(languageCode);
    _dio.options.headers['Accept-Language'] = normalized;
    _dio.options.headers['locale'] = normalized;
  }

  static String normalizeLanguageCode(String? languageCode) {
    final normalized = languageCode?.trim().toLowerCase() ?? '';
    if (normalized.startsWith('ar')) return 'ar';
    if (normalized.startsWith('en')) return 'en';
    return _fallbackLanguageCode;
  }
}
