import 'dart:convert';

import 'package:asemaa_elkoon/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:asemaa_elkoon/features/notifications/data/datasources/notification_local_data_source.dart';
import 'package:asemaa_elkoon/features/notifications/data/models/notification_model.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  group('NotificationLocalDataSourceImpl', () {
    late NotificationLocalDataSourceImpl dataSource;

    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      dataSource = NotificationLocalDataSourceImpl(
        prefs: prefs,
        authLocalDataSource: _FakeAuthLocalDataSource(role: 'user'),
      );
    });

    tearDown(() {
      dataSource.dispose();
    });

    test('ignores duplicate notifications by id', () {
      final notification = _notification(
        id: 'a',
        createdAt: DateTime(2026, 5, 19, 10),
      );

      dataSource.add(notification);
      dataSource.add(notification);

      expect(dataSource.getAll(), hasLength(1));
    });

    test(
      'syncFromRemote preserves local read state and merges local-only items',
      () {
        final localRead = _notification(
          id: 'shared',
          isRead: true,
          createdAt: DateTime(2026, 5, 19, 9),
        );
        final localOnly = _notification(
          id: 'local-only',
          createdAt: DateTime(2026, 5, 19, 8),
        );
        final remoteShared = _notification(
          id: 'shared',
          isRead: false,
          createdAt: DateTime(2026, 5, 19, 9),
        );
        final remoteNew = _notification(
          id: 'remote-new',
          createdAt: DateTime(2026, 5, 19, 11),
        );

        dataSource.add(localRead);
        dataSource.add(localOnly);

        dataSource.syncFromRemote([remoteShared, remoteNew]);

        final result = dataSource.getAll();
        expect(result.map((item) => item.id), [
          'remote-new',
          'shared',
          'local-only',
        ]);
        expect(result.firstWhere((item) => item.id == 'shared').isRead, isTrue);
      },
    );

    test('hydrates persisted notifications from storage', () async {
      final storedNotification = _notification(
        id: 'persisted',
        isRead: true,
        createdAt: DateTime(2026, 5, 20, 9),
      );

      SharedPreferences.setMockInitialValues({
        'notifications_cache_v2::user::user-1': jsonEncode([
          storedNotification.toStorageJson(),
        ]),
      });

      final prefs = await SharedPreferences.getInstance();
      final hydrated = NotificationLocalDataSourceImpl(
        prefs: prefs,
        authLocalDataSource: _FakeAuthLocalDataSource(role: 'user'),
      );
      addTearDown(hydrated.dispose);

      final result = hydrated.getAll();
      expect(result, hasLength(1));
      expect(result.single.id, 'persisted');
      expect(result.single.isRead, isTrue);
    });

    test(
      'background persistence honors the saved English app locale',
      () async {
        SharedPreferences.setMockInitialValues({'CACHED_LANGUAGE_CODE': 'en'});
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('auth_token', 'token');
        await prefs.setString('auth_role', 'user');
        await prefs.setString('notification_account_key', 'user-1');

        await NotificationLocalDataSourceImpl.persistRemoteMessage(
          RemoteMessage.fromMap({
            'messageId': 'bg-1',
            'sentTime': DateTime.utc(2026, 5, 20, 10).millisecondsSinceEpoch,
            'data': {
              'title_en': 'Assigned order',
              'title_ar': 'تم تعيين طلب',
              'message_en': 'Open the order',
              'type': 'notify_user_status',
              'message_ar': 'افتح الطلب',
            },
            'notification': {'title': 'تم تعيين طلب', 'body': 'افتح الطلب'},
          }),
        );

        final hydrated = NotificationLocalDataSourceImpl(
          prefs: prefs,
          authLocalDataSource: _FakeAuthLocalDataSource(role: 'user'),
        );
        addTearDown(hydrated.dispose);

        final stored = hydrated.getAll();
        expect(stored, hasLength(1));
        expect(stored.single.title, 'Assigned order');
        expect(stored.single.body, 'Open the order');
      },
    );

    test('ignores legacy global cache for a new scoped session', () async {
      final storedNotification = _notification(
        id: 'legacy',
        createdAt: DateTime(2026, 5, 20, 9),
      );

      SharedPreferences.setMockInitialValues({
        'notifications_cache_v1': jsonEncode([
          storedNotification.toStorageJson(),
        ]),
      });

      final prefs = await SharedPreferences.getInstance();
      final hydrated = NotificationLocalDataSourceImpl(
        prefs: prefs,
        authLocalDataSource: _FakeAuthLocalDataSource(role: 'user'),
      );
      addTearDown(hydrated.dispose);

      expect(hydrated.getAll(), isEmpty);
    });

    test('background persistence ignores unknown FCM types', () async {
      SharedPreferences.setMockInitialValues({
        'auth_token': 'token',
        'auth_role': 'user',
        'notification_account_key': 'user-1',
      });

      await NotificationLocalDataSourceImpl.persistRemoteMessage(
        RemoteMessage.fromMap({
          'messageId': 'unknown-1',
          'sentTime': DateTime.utc(2026, 5, 20, 10).millisecondsSinceEpoch,
          'data': {
            'title_en': 'Unknown',
            'message_en': 'Should be ignored',
            'type': 'unknown_type',
          },
        }),
      );

      final prefs = await SharedPreferences.getInstance();
      final hydrated = NotificationLocalDataSourceImpl(
        prefs: prefs,
        authLocalDataSource: _FakeAuthLocalDataSource(role: 'user'),
      );
      addTearDown(hydrated.dispose);

      expect(hydrated.getAll(), isEmpty);
    });

    test('background persistence accepts maintenance_order user FCM', () async {
      SharedPreferences.setMockInitialValues({
        'auth_token': 'token',
        'auth_role': 'user',
        'notification_account_key': 'user-1',
        'CACHED_LANGUAGE_CODE': 'en',
      });

      await NotificationLocalDataSourceImpl.persistRemoteMessage(
        RemoteMessage.fromMap({
          'messageId': 'maintenance-1',
          'sentTime': DateTime.utc(2026, 5, 20, 10).millisecondsSinceEpoch,
          'data': {
            'order_id': '425',
            'title_ar': 'طلب الصيانة',
            'title_en': 'Maintenance Request',
            'message_ar': 'سيصل الفني لإجراء الصيانة خلال أقرب مدة ممكنة',
            'message_en':
                'The technician will arrive for maintenance as soon as possible',
            'status': 'arrived',
            'type': 'maintenance_order',
          },
        }),
      );

      final prefs = await SharedPreferences.getInstance();
      final hydrated = NotificationLocalDataSourceImpl(
        prefs: prefs,
        authLocalDataSource: _FakeAuthLocalDataSource(role: 'user'),
      );
      addTearDown(hydrated.dispose);

      final stored = hydrated.getAll();
      expect(stored, hasLength(1));
      expect(stored.single.title, 'Maintenance Request');
      expect(stored.single.data['type'], 'maintenance_order');
      expect(stored.single.data['order_id'], '425');
    });
  });
}

NotificationModel _notification({
  required String id,
  required DateTime createdAt,
  bool isRead = false,
}) {
  return NotificationModel(
    id: id,
    title: 'Title $id',
    body: 'Body $id',
    data: {'id': id},
    isRead: isRead,
    createdAt: createdAt,
  );
}

class _FakeAuthLocalDataSource implements AuthLocalDataSource {
  final String? role;

  _FakeAuthLocalDataSource({required this.role});

  @override
  Future<void> clearRole() async {}

  @override
  Future<void> clearToken() async {}

  @override
  Future<void> clearNotificationAccountKey() async {}

  @override
  String? getRole() => role;

  @override
  String? getToken() => 'token';

  @override
  String? getSavedFcmToken() => null;

  @override
  String? getNotificationAccountKey() => 'user-1';

  @override
  Future<void> saveRole(String role) async {}

  @override
  Future<void> saveFcmToken(String fcmToken) async {}

  @override
  Future<void> saveNotificationAccountKey(String accountKey) async {}

  @override
  Future<void> saveToken(String token) async {}
}
