import 'package:asemaa_elkoon/core/services/app_locale_provider.dart';
import 'package:asemaa_elkoon/features/notifications/data/models/notification_model.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  setUp(() {
    AppLocaleProvider.set('ar');
  });

  group('NotificationModel.fromApiJson', () {
    test('preserves top-level id inside notification data for routing', () {
      final model = NotificationModel.fromApiJson({
        'id': 123,
        'created_at': '2026-05-20T10:00:00Z',
        'data': {'title_en': 'Assigned', 'message_en': 'Open order'},
      });

      expect(model.data['id'], 123);
    });

    test('prefers the notification status over nested order status', () {
      final model = NotificationModel.fromApiJson({
        'id': 123,
        'status': 'rejected',
        'created_at': '2026-05-20T10:00:00Z',
        'data': {
          'status': 'accepted',
          'title_en': 'Rejected order',
          'message_en': 'This order was rejected',
        },
      });

      expect(model.data['status'], 'rejected');
    });

    test('prefers top-level text over stale nested data text', () {
      AppLocaleProvider.set('en');

      final model = NotificationModel.fromApiJson({
        'id': 123,
        'status': 'rejected',
        'title_en': 'Order status has been updated',
        'message_en': 'The technician changed the order status to rejected',
        'created_at': '2026-05-20T10:00:00Z',
        'data': {
          'status': 'assigned',
          'title_en': 'Order status has been updated',
          'message_en': 'The technician changed the order status to assigned',
        },
      });

      expect(model.data['status'], 'rejected');
      expect(model.title, 'Order status has been updated');
      expect(model.body, 'The technician changed the order status to rejected');
    });

    test('reads body aliases from top-level payload text', () {
      AppLocaleProvider.set('en');

      final model = NotificationModel.fromApiJson({
        'id': 123,
        'title_en': 'Order status has been updated',
        'body_en': 'The technician changed the order status to rejected',
        'created_at': '2026-05-20T10:00:00Z',
        'data': const {},
      });

      expect(model.title, 'Order status has been updated');
      expect(model.body, 'The technician changed the order status to rejected');
    });
  });

  group('NotificationModel.fromRemoteMessage', () {
    test(
      'prefers localized data over raw notification text in English mode',
      () {
        AppLocaleProvider.set('en');

        final model = NotificationModel.fromRemoteMessage(
          _remoteMessage(
            notificationTitle: 'تم تعيين طلب',
            notificationBody: 'افتح الطلب',
            data: {
              'title_en': 'Assigned order',
              'title_ar': 'تم تعيين طلب',
              'message_en': 'Open the order',
              'message_ar': 'افتح الطلب',
            },
          ),
        );

        expect(model.title, 'Assigned order');
        expect(model.body, 'Open the order');
      },
    );

    test('normalizes Arabic locale variants before picking payload text', () {
      AppLocaleProvider.set('ar_SA');

      final model = NotificationModel.fromRemoteMessage(
        _remoteMessage(
          notificationTitle: 'Assigned order',
          notificationBody: 'Open the order',
          data: {
            'title_en': 'Assigned order',
            'title_ar': 'تم تعيين طلب',
            'message_en': 'Open the order',
            'message_ar': 'افتح الطلب',
          },
        ),
      );

      expect(model.title, 'تم تعيين طلب');
      expect(model.body, 'افتح الطلب');
    });

    test('derives stable FCM id from existing payload keys', () {
      final first = NotificationModel.fromRemoteMessage(
        _remoteMessage(
          messageId: 'firebase-1',
          notificationTitle: 'Order status has been updated',
          notificationBody: 'The technician changed the order status',
          data: {
            'type': 'technician_change_status',
            'order_id': '425',
            'status': 'arrived',
            'title_en': 'Order status has been updated',
            'message_en':
                'The technician changed the order status to On the Way',
          },
        ),
      );
      final duplicate = NotificationModel.fromRemoteMessage(
        _remoteMessage(
          messageId: 'firebase-2',
          notificationTitle: 'Order status has been updated',
          notificationBody: 'The technician changed the order status',
          data: {
            'type': 'technician_change_status',
            'order_id': '425',
            'status': 'arrived',
            'title_en': 'Order status has been updated',
            'message_en':
                'The technician changed the order status to On the Way',
          },
        ),
      );

      expect(first.id, duplicate.id);
      expect(first.id, startsWith('fcm::'));
    });

    test('keeps different status-change FCM events separate', () {
      final arrived = NotificationModel.fromRemoteMessage(
        _remoteMessage(
          notificationTitle: 'Order status has been updated',
          notificationBody: 'The technician changed the order status',
          data: {
            'type': 'technician_change_status',
            'order_id': '425',
            'status': 'arrived',
            'title_en': 'Order status has been updated',
            'message_en':
                'The technician changed the order status to On the Way',
          },
        ),
      );
      final inProgress = NotificationModel.fromRemoteMessage(
        _remoteMessage(
          notificationTitle: 'Order status has been updated',
          notificationBody: 'The technician changed the order status',
          data: {
            'type': 'technician_change_status',
            'order_id': '425',
            'status': 'in_progress',
            'title_en': 'Order status has been updated',
            'message_en':
                'The technician changed the order status to In Progress',
          },
        ),
      );

      expect(arrived.id, isNot(inProgress.id));
    });

    test('uses Firebase message id when no stable payload key exists', () {
      final model = NotificationModel.fromRemoteMessage(
        _remoteMessage(
          messageId: 'firebase-only',
          notificationTitle: 'Plain notification',
          notificationBody: 'Plain body',
          data: const {},
        ),
      );

      expect(model.id, 'firebase-only');
    });
  });

  group('NotificationModel.fromStorageJson', () {
    test('rehydrates cached notifications using the current app locale', () {
      AppLocaleProvider.set('en');

      final model = NotificationModel.fromStorageJson({
        'id': 'cached',
        'title': 'تم تعيين طلب',
        'body': 'افتح الطلب',
        'is_read': false,
        'created_at': '2026-05-20T10:00:00Z',
        'data': {
          'title_en': 'Assigned order',
          'title_ar': 'تم تعيين طلب',
          'message_en': 'Open the order',
          'message_ar': 'افتح الطلب',
        },
      });

      expect(model.title, 'Assigned order');
      expect(model.body, 'Open the order');
    });
  });
}

RemoteMessage _remoteMessage({
  required String notificationTitle,
  required String notificationBody,
  required Map<String, dynamic> data,
  String? messageId = 'msg-1',
  DateTime? sentTime,
}) {
  final map = <String, dynamic>{
    'data': data,
    'notification': {'title': notificationTitle, 'body': notificationBody},
  };
  if (messageId != null) {
    map['messageId'] = messageId;
  }
  map['sentTime'] =
      (sentTime ?? DateTime.utc(2026, 5, 20, 10)).millisecondsSinceEpoch;
  return RemoteMessage.fromMap(map);
}
