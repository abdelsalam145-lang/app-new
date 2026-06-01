import 'dart:developer';

import 'package:asemaa_elkoon/core/di/injection_container.dart' as di;
import 'package:asemaa_elkoon/core/services/app_locale_provider.dart';
import 'package:asemaa_elkoon/core/services/local_notification_service.dart';
import 'package:asemaa_elkoon/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:asemaa_elkoon/features/notifications/data/datasources/notification_fcm_handler.dart';
import 'package:asemaa_elkoon/features/shared/app/asemaa_app.dart';
import 'package:asemaa_elkoon/features/shared/config/app_config.dart';
import 'package:asemaa_elkoon/firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Initialises platform services, dependency injection, and launches the app.
///
/// Auth-state resolution (token validity, role, onboarding flag) has been
/// moved into [SplashCubit] so it runs on the first frame rather than
/// blocking [runApp]. This keeps bootstrap focused on infra concerns only.
Future<void> bootstrap(AppConfig config) async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await AppLocaleProvider.load();
  await LocalNotificationService.init();
  await di.initForFlavor(config);
  await di.sl<NotificationFcmHandler>().init();

  final authLocal = di.sl<AuthLocalDataSource>();
  final currentFcmToken = await FirebaseMessaging.instance.getToken() ?? '';
  final savedFcmToken = authLocal.getSavedFcmToken() ?? '';
  final hasAuthSession = (authLocal.getToken() ?? '').isNotEmpty;

  if (hasAuthSession && currentFcmToken.isNotEmpty) {
    if (savedFcmToken.isEmpty) {
      log(
        'FCM token has not been confirmed with backend for this session. '
        'If notifications do not arrive, log out and log in again.',
        name: 'Bootstrap',
      );
    } else if (savedFcmToken != currentFcmToken) {
      log(
        'FCM token changed after login, but backend has no dedicated sync endpoint. '
        'Notifications will not arrive until the user logs out and back in.',
        name: 'Bootstrap',
      );
    }
  }

  runApp(AsemaaApp(config: config));
}
