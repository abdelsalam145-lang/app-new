import 'dart:developer';

import 'package:asemaa_elkoon/core/constants/api_endpoints.dart';
import 'package:asemaa_elkoon/core/error/app_error_messages.dart';
import 'package:asemaa_elkoon/core/error/app_exception.dart';
import 'package:asemaa_elkoon/core/network/dio_client.dart';
import 'package:asemaa_elkoon/features/notifications/data/models/notification_model.dart';
import 'package:dio/dio.dart';

abstract class NotificationRemoteDataSource {
  Future<List<NotificationModel>> getNotifications();
}

class NotificationRemoteDataSourceImpl implements NotificationRemoteDataSource {
  static const _logName = 'NotificationRemoteDataSource';

  @override
  Future<List<NotificationModel>> getNotifications() async {
    try {
      final response = await DioClient.instance.get(ApiEndpoints.notification);
      final payload = response.data;
      if (payload is! Map<String, dynamic>) {
        throw AppException.localized(AppErrorMessageKey.invalidResponse);
      }

      final items = payload['data'];
      if (items is! List) {
        throw AppException.localized(AppErrorMessageKey.emptyResponse);
      }

      return items
          .whereType<Map>()
          .map((item) => Map<String, dynamic>.from(item))
          .where(_isMobileNotification)
          .map(NotificationModel.fromApiJson)
          .toList(growable: false);
    } on DioException catch (e) {
      throw AppException.fromDio(e);
    }
  }

  // Filament admin-panel notifications are persisted server-side for the web
  // dashboard. They carry UI-only metadata (icon, color, viewData) and no
  // business identifiers, so the mobile app cannot route them — drop them
  // here until the backend stops emitting them to mobile users.
  static bool _isMobileNotification(Map<String, dynamic> item) {
    final data = item['data'];
    final innerFormat = data is Map ? data['format'] : null;
    final format = item['format'] ?? innerFormat;
    if (format?.toString().toLowerCase() == 'filament') {
      log(
        'dropping filament-format notification id=${item['id']} '
        'created_at=${item['created_at']}',
        name: _logName,
      );
      return false;
    }
    return true;
  }
}
