import 'package:asemaa_elkoon/core/constants/api_endpoints.dart';
import 'package:asemaa_elkoon/core/error/app_exception.dart';
import 'package:asemaa_elkoon/core/error/app_error_messages.dart';
import 'package:asemaa_elkoon/features/settings/domain/entities/support_info.dart';
import 'package:dio/dio.dart';

abstract class SettingsRemoteDataSource {
  Future<void> toggleNotifications(bool enabled);
  Future<String> getTerms();
  Future<String> getPolicy();
  Future<SupportInfo> getSupport();
}

class SettingsRemoteDataSourceImpl implements SettingsRemoteDataSource {
  static const List<String> _wrapperKeys = ['data', 'result', 'payload'];
  static const List<String> _fallbackContentKeys = [
    'content',
    'body',
    'text',
    'value',
    'description',
  ];
  static const List<String> _ignoredMetadataKeys = [
    'status',
    'message',
    'code',
    'success',
    'errors',
  ];

  final Dio _dio;
  const SettingsRemoteDataSourceImpl(this._dio);

  @override
  Future<void> toggleNotifications(bool enabled) async {
    try {
      await _dio.post(
        ApiEndpoints.controlNotification,
        data: FormData.fromMap({'new_notify': enabled ? 1 : 0}),
      );
    } on DioException catch (e) {
      throw AppException.fromDio(
        e,
        fallbackKey: AppErrorMessageKey.notificationToggle,
        ignoreServerMessage: true,
      );
    }
  }

  @override
  Future<String> getTerms() async {
    try {
      final response = await _dio.get(ApiEndpoints.terms);
      return _extractContent(response.data, preferredKeys: const ['terms']);
    } on DioException catch (e) {
      throw AppException.fromDio(
        e,
        fallbackKey: AppErrorMessageKey.settingsContentLoad,
      );
    }
  }

  @override
  Future<String> getPolicy() async {
    try {
      final response = await _dio.get(ApiEndpoints.policy);
      return _extractContent(response.data, preferredKeys: const ['policy']);
    } on DioException catch (e) {
      throw AppException.fromDio(
        e,
        fallbackKey: AppErrorMessageKey.settingsContentLoad,
      );
    }
  }

  @override
  Future<SupportInfo> getSupport() async {
    try {
      final response = await _dio.get(ApiEndpoints.support);
      final data = response.data as Map<String, dynamic>;
      final payload = data['data'] is Map
          ? data['data'] as Map<String, dynamic>
          : data;
      final message = payload['message']?.toString() ?? '';
      final rawNumbers = payload['numbers'];
      final numbers = rawNumbers is List
          ? rawNumbers.map((e) => e.toString()).toList()
          : <String>[];
      return SupportInfo(message: message, numbers: numbers);
    } on DioException catch (e) {
      throw AppException.fromDio(
        e,
        fallbackKey: AppErrorMessageKey.settingsContentLoad,
      );
    }
  }

  String _extractContent(
    dynamic rawData, {
    required List<String> preferredKeys,
  }) {
    if (rawData == null) return '';

    if (rawData is String) {
      return rawData.trim();
    }

    if (rawData is Iterable) {
      for (final item in rawData) {
        final extracted = _extractContent(item, preferredKeys: preferredKeys);
        if (extracted.isNotEmpty) return extracted;
      }
      return '';
    }

    if (rawData is Map) {
      for (final key in [...preferredKeys, ..._fallbackContentKeys]) {
        final extracted = _extractContent(
          rawData[key],
          preferredKeys: preferredKeys,
        );
        if (extracted.isNotEmpty) return extracted;
      }

      for (final key in _wrapperKeys) {
        final extracted = _extractContent(
          rawData[key],
          preferredKeys: preferredKeys,
        );
        if (extracted.isNotEmpty) return extracted;
      }

      for (final entry in rawData.entries) {
        final normalizedKey = entry.key.toString().toLowerCase();
        if (_ignoredMetadataKeys.contains(normalizedKey)) continue;

        final extracted = _extractContent(
          entry.value,
          preferredKeys: preferredKeys,
        );
        if (extracted.isNotEmpty) return extracted;
      }
    }

    return '';
  }
}
