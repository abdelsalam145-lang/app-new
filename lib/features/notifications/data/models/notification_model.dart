import 'package:asemaa_elkoon/core/helper/backend_date_parser.dart';
import 'package:asemaa_elkoon/core/services/app_locale_provider.dart';
import 'package:asemaa_elkoon/features/notifications/domain/entities/notification_entity.dart';
import 'package:asemaa_elkoon/features/notifications/shared/notification_localized_text.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

class NotificationModel extends NotificationEntity {
  static const BackendDateDisplayMode _dateDisplayMode =
      BackendDateDisplayMode.convertToLocal;

  const NotificationModel({
    required super.id,
    required super.title,
    required super.body,
    required super.data,
    required super.isRead,
    required super.createdAt,
  });

  factory NotificationModel.fromRemoteMessage(RemoteMessage message) {
    final title = _localizedOrFallback(
      message.data,
      'title',
      fallback: message.notification?.title,
    );
    final body = _localizedOrFallback(
      message.data,
      'message',
      fallback: message.notification?.body,
    );

    return NotificationModel(
      id: fcmStableId(message),
      title: title,
      body: body,
      data: message.data,
      isRead: false,
      createdAt: message.sentTime ?? DateTime.now(),
    );
  }

  static String fcmStableId(RemoteMessage message) {
    final explicitId = _firstNonEmpty([message.data['notification_id']]);
    if (explicitId != null) return explicitId;

    final derivedId = _derivedFcmId(message);
    if (derivedId != null) return derivedId;

    final messageId = message.messageId?.trim();
    if (messageId != null && messageId.isNotEmpty) return messageId;

    return DateTime.now().millisecondsSinceEpoch.toString();
  }

  static int fcmDisplayId(RemoteMessage message) {
    final stableId = fcmStableId(message);
    return stableId.hashCode & 0x7fffffff;
  }

  factory NotificationModel.fromApiJson(Map<String, dynamic> json) {
    final data = _mergeRouteData(json);
    final title = _localeText(data, 'title');
    final body = _localeText(data, 'message');
    final createdAtRaw = json['created_at']?.toString();
    // Treat as read if the backend sends is_read: true or a non-null read_at.
    final isRead = json['is_read'] == true || json['read_at'] != null;

    return NotificationModel(
      id: _buildApiId(title: title, body: body, createdAtRaw: createdAtRaw),
      title: title,
      body: body,
      data: Map<String, dynamic>.from(data),
      isRead: isRead,
      createdAt:
          BackendDateParser.parseUtc(
            createdAtRaw,
            displayMode: _dateDisplayMode,
          ) ??
          DateTime.now(),
    );
  }

  factory NotificationModel.fromEntity(NotificationEntity entity) {
    return NotificationModel(
      id: entity.id,
      title: entity.title,
      body: entity.body,
      data: entity.data,
      isRead: entity.isRead,
      createdAt: entity.createdAt,
    );
  }

  NotificationModel withRead() => NotificationModel(
    id: id,
    title: title,
    body: body,
    data: data,
    isRead: true,
    createdAt: createdAt,
  );

  Map<String, dynamic> toStorageJson() => {
    'id': id,
    'title': title,
    'body': body,
    'data': data,
    'is_read': isRead,
    'created_at': createdAt.toIso8601String(),
  };

  factory NotificationModel.fromStorageJson(Map<String, dynamic> json) {
    final rawData = json['data'];
    final data = rawData is Map
        ? Map<String, dynamic>.from(rawData)
        : const <String, dynamic>{};
    final storedTitle = json['title']?.toString();
    final storedBody = json['body']?.toString();

    return NotificationModel(
      id: json['id']?.toString() ?? '',
      title: _localizedOrFallback(data, 'title', fallback: storedTitle),
      body: _localizedOrFallback(data, 'message', fallback: storedBody),
      data: data,
      isRead: json['is_read'] == true,
      createdAt:
          DateTime.tryParse(json['created_at']?.toString() ?? '') ??
          DateTime.now(),
    );
  }

  static String _localeText(Map<String, dynamic> data, String key) {
    return NotificationLocalizedText.resolve(
      data,
      key,
      localeCode: AppLocaleProvider.code,
    );
  }

  static String _localizedOrFallback(
    Map<String, dynamic> data,
    String key, {
    String? fallback,
  }) {
    final localized = _localeText(data, key);
    if (localized.isNotEmpty) return localized;

    final trimmedFallback = fallback?.trim();
    if (trimmedFallback == null || trimmedFallback.isEmpty) {
      return '';
    }

    return trimmedFallback;
  }

  static String _buildApiId({
    required String title,
    required String body,
    required String? createdAtRaw,
  }) {
    final createdAt = createdAtRaw?.trim() ?? '';
    return 'api::$createdAt::$title::$body';
  }

  static String? _derivedFcmId(RemoteMessage message) {
    final data = message.data;
    final values = [
      data['type'] ?? data['notification_type'],
      data['order_id'] ?? data['orderId'],
      data['status'],
      data['title_en'],
      data['title_ar'],
      data['message_en'],
      data['message_ar'],
      data['body_en'],
      data['body_ar'],
    ];
    final parts = <String>[];
    for (final value in values) {
      final text = value?.toString().trim() ?? '';
      if (text.isNotEmpty) parts.add(text);
    }

    if (parts.isEmpty) return null;

    final sentAt = message.sentTime?.toUtc().toIso8601String();
    if (sentAt != null && sentAt.isNotEmpty) parts.add(sentAt);

    return 'fcm::${parts.join('::')}';
  }

  static String? _firstNonEmpty(Iterable<dynamic> values) {
    for (final value in values) {
      final text = value?.toString().trim() ?? '';
      if (text.isNotEmpty) return text;
    }
    return null;
  }

  static Map<String, dynamic> _mergeRouteData(Map<String, dynamic> json) {
    final nestedData = _asStringKeyMap(json['data']);
    final merged = <String, dynamic>{...nestedData};

    for (final key in const [
      'id',
      'order_id',
      'orderId',
      'type',
      'notification_type',
      'title',
      'title_en',
      'title_ar',
      'message',
      'message_en',
      'message_ar',
      'body',
      'body_en',
      'body_ar',
      'notification_title',
      'notification_title_en',
      'notification_title_ar',
      'notification_body',
      'notification_body_en',
      'notification_body_ar',
      'text',
      'text_en',
      'text_ar',
      'city',
      'manager_city',
      'status',
      'screen',
    ]) {
      final value = json[key];
      if (value != null) {
        merged.putIfAbsent(key, () => value);
      }
    }

    // The notification-level status describes this event and should override
    // any stale order status nested in the payload.
    final topStatus = json['status'];
    if (topStatus != null) {
      merged['status'] = topStatus;
    }

    for (final key in const [
      'title',
      'title_en',
      'title_ar',
      'message',
      'message_en',
      'message_ar',
      'body',
      'body_en',
      'body_ar',
      'notification_title',
      'notification_title_en',
      'notification_title_ar',
      'notification_body',
      'notification_body_en',
      'notification_body_ar',
      'text',
      'text_en',
      'text_ar',
    ]) {
      final value = json[key];
      if (value != null) {
        merged[key] = value;
      }
    }

    final order = _asStringKeyMap(json['order']);
    if (order.isNotEmpty) {
      merged.putIfAbsent('order', () => order);
    }

    return merged;
  }

  static Map<String, dynamic> _asStringKeyMap(dynamic value) {
    if (value is Map<String, dynamic>) {
      return value;
    }
    if (value is Map) {
      return Map<String, dynamic>.from(value);
    }
    return const <String, dynamic>{};
  }
}
