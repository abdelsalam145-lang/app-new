import 'dart:developer';

import 'package:asemaa_elkoon/core/services/local_notification_service.dart';
import 'package:asemaa_elkoon/features/notifications/data/datasources/notification_local_data_source.dart';
import 'package:asemaa_elkoon/features/shared/app/bootstrap.dart';
import 'package:asemaa_elkoon/features/shared/config/app_config.dart';
import 'package:asemaa_elkoon/firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/widgets.dart';

/// Top-level background message handler — runs in a separate isolate.
///
/// The isolate has no shared memory with the main app. It must reinitialise
/// Firebase and LocalNotificationService from scratch before showing the
/// notification. The notification will appear in the system tray; when the
/// user taps it, getInitialMessage() or onMessageOpenedApp picks it up and
/// adds it to the in-memory store in the main isolate.
@pragma('vm:entry-point')
Future<void> _fcmBackgroundHandler(RemoteMessage message) async {
  WidgetsFlutterBinding.ensureInitialized();
  log(
    'background message '
    'id=${message.messageId} '
    'title=${message.notification?.title} '
    'body=${message.notification?.body} '
    'data=${message.data}',
    name: 'FcmBackgroundHandler',
  );
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  if (!await NotificationLocalDataSourceImpl.shouldHandleRemoteMessage(
    message,
  )) {
    log(
      'ignored background message for foreign recipient data=${message.data}',
      name: 'FcmBackgroundHandler',
    );
    return;
  }
  await LocalNotificationService.init(requestPermissions: false);
  await NotificationLocalDataSourceImpl.persistRemoteMessage(message);
  await LocalNotificationService.show(message);
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  FirebaseMessaging.onBackgroundMessage(_fcmBackgroundHandler);
  await bootstrap(AppConfig.unified);
}
