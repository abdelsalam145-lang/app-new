import 'dart:io';

import 'package:asemaa_elkoon/core/error/app_error_messages.dart';
import 'package:dio/dio.dart';

/// Thrown by data-source methods when the server returns an error or the
/// network is unreachable.  Carries a user-facing [message].
class AppException implements Exception {
  final String message;
  final int? statusCode;

  const AppException({required this.message, this.statusCode});

  factory AppException.localized(AppErrorMessageKey key, {int? statusCode}) {
    return AppException(
      message: AppErrorMessages.resolve(key),
      statusCode: statusCode,
    );
  }

  factory AppException.fromDio(
    DioException error, {
    AppErrorMessageKey fallbackKey = AppErrorMessageKey.generic,
    bool ignoreServerMessage = false,
  }) {
    if (error.type == DioExceptionType.connectionTimeout ||
        error.type == DioExceptionType.receiveTimeout ||
        error.type == DioExceptionType.sendTimeout) {
      return AppException.localized(AppErrorMessageKey.timeout);
    }

    if (error.type == DioExceptionType.connectionError ||
        error.type == DioExceptionType.badCertificate ||
        error.error is SocketException) {
      return AppException.localized(AppErrorMessageKey.connection);
    }

    if (!ignoreServerMessage) {
      final serverMessage = _extractServerMessage(error.response?.data);
      if (serverMessage != null) {
        return AppException(
          message: serverMessage,
          statusCode: error.response?.statusCode,
        );
      }
    }

    return AppException.localized(
      fallbackKey,
      statusCode: error.response?.statusCode,
    );
  }

  @override
  String toString() => 'AppException(${statusCode ?? '-'}): $message';

  static String? _extractServerMessage(dynamic data) {
    if (data is Map<String, dynamic>) {
      final directMessage = data['message'] as String?;
      if (directMessage != null && directMessage.trim().isNotEmpty) {
        return directMessage;
      }
      return _extractValidationMessage(data['errors']);
    }
    if (data is Map) {
      final message = data['message'];
      if (message is String && message.trim().isNotEmpty) {
        return message;
      }
      return _extractValidationMessage(data['errors']);
    }
    return null;
  }

  static String? _extractValidationMessage(dynamic errors) {
    if (errors is Map<String, dynamic>) {
      for (final entry in errors.entries) {
        final message = _firstErrorMessage(entry.value);
        if (message != null) {
          return '${entry.key}: $message';
        }
      }
    }

    if (errors is Map) {
      for (final entry in errors.entries) {
        final message = _firstErrorMessage(entry.value);
        if (message != null) {
          return '${entry.key}: $message';
        }
      }
    }

    return null;
  }

  static String? _firstErrorMessage(dynamic value) {
    if (value is String && value.trim().isNotEmpty) {
      return value;
    }

    if (value is Iterable) {
      for (final item in value) {
        final message = _firstErrorMessage(item);
        if (message != null) return message;
      }
    }

    return null;
  }
}
