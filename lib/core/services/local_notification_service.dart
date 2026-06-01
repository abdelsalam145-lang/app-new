import 'dart:convert';
import 'dart:io';

import 'package:asemaa_elkoon/core/services/app_locale_provider.dart';
import 'package:asemaa_elkoon/features/notifications/data/models/notification_model.dart';
import 'package:asemaa_elkoon/features/notifications/shared/notification_localized_text.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

/// Wraps flutter_local_notifications for:
///   • One-time channel + plugin initialisation (call init() on app start and
///     again at the top of the FCM background isolate handler).
///   • Showing a system notification from any message, including data-only FCM
///     messages that the OS would otherwise silently discard.
class LocalNotificationService {
  LocalNotificationService._();

  static const _channelId = 'asemaa_high_importance';
  static const _channelName = 'Asemaa Notifications';

  static final _plugin = FlutterLocalNotificationsPlugin();

  /// Set by [NotificationFcmHandler] so foreground notification taps trigger
  /// the same navigation flow as background FCM taps.
  static void Function(Map<String, dynamic>)? onTap;

  static final _androidChannel = AndroidNotificationChannel(
    _channelId,
    _channelName,
    importance: Importance.high,
    playSound: true,
  );

  static Future<void> init({bool requestPermissions = true}) async {
    // Create the Android notification channel (idempotent — safe to call
    // multiple times from both the main isolate and the background isolate).
    await _plugin.initialize(
      const InitializationSettings(
        android: AndroidInitializationSettings('@mipmap/ic_launcher'),
        iOS: DarwinInitializationSettings(),
      ),
      onDidReceiveNotificationResponse: (response) {
        final payload = response.payload;
        if (payload == null || payload.isEmpty) return;
        try {
          final data = jsonDecode(payload) as Map<String, dynamic>;
          onTap?.call(data);
        } catch (_) {}
      },
    );

    final androidImpl = _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    await androidImpl?.createNotificationChannel(_androidChannel);
    if (requestPermissions) {
      await androidImpl?.requestNotificationsPermission();
    }

    final iosImpl = _plugin
        .resolvePlatformSpecificImplementation<
          IOSFlutterLocalNotificationsPlugin
        >();
    if (requestPermissions) {
      await iosImpl?.requestPermissions(alert: true, badge: true, sound: true);
    }
  }

  static Future<void> show(RemoteMessage message) async {
    // Load locale in case this runs in the FCM background isolate where
    // AppLocaleProvider hasn't been seeded yet.
    final locale = await AppLocaleProvider.load();
    final data = message.data;
    final title = NotificationLocalizedText.resolve(
      data,
      'title',
      localeCode: locale,
      fallback: message.notification?.title,
    );
    final body = NotificationLocalizedText.resolve(
      data,
      'message',
      localeCode: locale,
      fallback: message.notification?.body,
    );

    if (title.isEmpty && body.isEmpty) return;

    await _plugin.show(
      // Use a stable ID so rapid duplicate messages replace each other
      // rather than stacking.
      NotificationModel.fcmDisplayId(message),
      title,
      body,
      NotificationDetails(
        android: AndroidNotificationDetails(
          _channelId,
          _channelName,
          importance: Importance.high,
          priority: Priority.high,
          icon: '@mipmap/ic_launcher',
        ),
        iOS: const DarwinNotificationDetails(
          presentAlert: true,
          presentBadge: true,
          presentSound: true,
        ),
      ),
      payload: message.data.isNotEmpty ? jsonEncode(message.data) : null,
    );
  }

  /// Whether the platform requires manual notification display for foreground
  /// FCM messages. iOS uses setForegroundNotificationPresentationOptions
  /// instead; Android does not show system banners for foreground messages
  /// unless we call show() manually.
  static bool get needsForegroundDisplay => Platform.isAndroid;
}
