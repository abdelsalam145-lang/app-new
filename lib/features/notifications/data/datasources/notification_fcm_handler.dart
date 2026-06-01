import 'dart:async';
import 'dart:developer';
import 'dart:io';

import 'package:asemaa_elkoon/core/services/local_notification_service.dart';
import 'package:asemaa_elkoon/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:asemaa_elkoon/features/notifications/data/datasources/notification_local_data_source.dart';
import 'package:asemaa_elkoon/features/notifications/data/models/notification_model.dart';
import 'package:asemaa_elkoon/features/notifications/shared/notification_recipient_resolver.dart';
import 'package:asemaa_elkoon/features/shared/config/app_role.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

class NotificationFcmHandler {
  static const _logName = 'NotificationFcmHandler';

  final NotificationLocalDataSource _localDataSource;
  final AuthLocalDataSource _authLocalDataSource;
  final List<StreamSubscription<dynamic>> _subs = [];

  final _tapController = StreamController<Map<String, dynamic>>.broadcast();

  // Terminated-state tap — captured during init(), consumed by cubit.
  Map<String, dynamic>? _initialTapPayload;

  NotificationFcmHandler(this._localDataSource, this._authLocalDataSource);

  Stream<Map<String, dynamic>> get tapPayloads => _tapController.stream;

  /// Returns the payload from a cold-start notification tap (terminated state)
  /// and clears it so subsequent calls return null.
  Map<String, dynamic>? consumeInitialTapPayload() {
    final payload = _initialTapPayload;
    _initialTapPayload = null;
    return payload;
  }

  Future<void> init() async {
    LocalNotificationService.onTap = (data) {
      if (data.isEmpty) return;
      log('local notification tapped payload=$data', name: _logName);
      _tapController.add(data);
    };

    final permission = await FirebaseMessaging.instance.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );
    log(
      'notification permission status=${permission.authorizationStatus.name}',
      name: _logName,
    );

    // Show system banners while the app is in the foreground (iOS only; no-op on Android)
    await FirebaseMessaging.instance
        .setForegroundNotificationPresentationOptions(
          alert: true,
          badge: true,
          sound: true,
        );

    await _logCurrentFcmToken();
    _listenForTokenRefresh();

    // App opened from terminated state via notification tap.
    // Cache the payload — the cubit isn't subscribed yet, so the broadcast
    // stream would miss it. Cubit reads it via consumeInitialTapPayload().
    final initial = await FirebaseMessaging.instance.getInitialMessage();
    if (initial != null) {
      if (!_shouldHandlePayload(initial.data)) {
        log(
          'ignored initial message for foreign recipient data=${initial.data}',
          name: _logName,
        );
      } else {
        log('initial message ${_describeMessage(initial)}', name: _logName);
        _localDataSource.add(NotificationModel.fromRemoteMessage(initial));
        if (initial.data.isNotEmpty) {
          log('initial notification payload=${initial.data}', name: _logName);
          _initialTapPayload = initial.data;
        }
      }
    }

    // Foreground messages — add to in-memory list and, on Android, show a
    // system banner (iOS uses setForegroundNotificationPresentationOptions).
    _subs.add(
      FirebaseMessaging.onMessage.listen((msg) async {
        if (!_shouldHandlePayload(msg.data)) {
          log(
            'ignored foreground message for foreign recipient data=${msg.data}',
            name: _logName,
          );
          return;
        }
        log('foreground message ${_describeMessage(msg)}', name: _logName);
        _localDataSource.add(NotificationModel.fromRemoteMessage(msg));
        if (LocalNotificationService.needsForegroundDisplay) {
          await LocalNotificationService.show(msg);
        }
      }),
    );

    // App brought to foreground by notification tap (was in background).
    _subs.add(
      FirebaseMessaging.onMessageOpenedApp.listen((msg) {
        if (!_shouldHandlePayload(msg.data)) {
          log(
            'ignored opened-app message for foreign recipient data=${msg.data}',
            name: _logName,
          );
          return;
        }
        log('opened-app message ${_describeMessage(msg)}', name: _logName);
        _localDataSource.add(NotificationModel.fromRemoteMessage(msg));
        if (msg.data.isNotEmpty) {
          log('message opened app payload=${msg.data}', name: _logName);
          _tapController.add(msg.data);
        }
      }),
    );
  }

  bool _shouldHandlePayload(Map<String, dynamic> payload) {
    if (!_hasActiveSession) return false;
    final sessionRole = _sessionRole;
    if (sessionRole == null) return false;
    return NotificationRecipientResolver.matchesSessionRoleStrict(
      payload,
      sessionRole: sessionRole,
    );
  }

  bool get _hasActiveSession {
    final token = _authLocalDataSource.getToken()?.trim() ?? '';
    final accountKey = _notificationAccountKey;
    return token.isNotEmpty && accountKey.isNotEmpty && _sessionRole != null;
  }

  String get _notificationAccountKey {
    final savedKey = _authLocalDataSource.getNotificationAccountKey()?.trim();
    if (savedKey != null && savedKey.isNotEmpty) return savedKey;

    final token = _authLocalDataSource.getToken()?.trim() ?? '';
    if (token.isEmpty) return '';
    return 'legacy-${_stableTokenHash(token)}';
  }

  AppRole? get _sessionRole {
    final rawRole = _authLocalDataSource.getRole()?.trim();
    if (rawRole == null || rawRole.isEmpty) return null;
    return parseAppRole(rawRole);
  }

  String _stableTokenHash(String token) {
    var hash = 0x811c9dc5;
    for (final codeUnit in token.codeUnits) {
      hash ^= codeUnit;
      hash = (hash * 0x01000193) & 0xffffffff;
    }
    return hash.toRadixString(16).padLeft(8, '0');
  }

  Future<void> _logCurrentFcmToken() async {
    try {
      if (Platform.isIOS) {
        String? apnsToken;
        for (int i = 0; i < 5; i++) {
          apnsToken = await FirebaseMessaging.instance.getAPNSToken();
          if (apnsToken != null) break;
          await Future.delayed(const Duration(seconds: 2));
        }
        if (apnsToken == null) return;
      }

      final token = await FirebaseMessaging.instance.getToken();
      if (token == null || token.isEmpty) {
        log('FCM token is empty', name: _logName);
        return;
      }

      log('FCM token=$token', name: _logName);
    } catch (e) {
      log('load FCM token failed error=$e', name: _logName);
    }
  }

  void _listenForTokenRefresh() {
    _subs.add(
      FirebaseMessaging.instance.onTokenRefresh.listen((token) {
        log('FCM token refreshed=$token', name: _logName);
        log(
          'FCM token refresh received; backend sync depends on auth flow because there is no dedicated endpoint',
          name: _logName,
        );
      }),
    );
  }

  String _describeMessage(RemoteMessage message) {
    return 'id=${message.messageId} '
        'title=${message.notification?.title} '
        'body=${message.notification?.body} '
        'data=${message.data}';
  }

  void dispose() {
    for (final sub in _subs) {
      sub.cancel();
    }
    _subs.clear();
    _tapController.close();
  }
}
