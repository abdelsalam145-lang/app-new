import 'package:asemaa_elkoon/features/notifications/domain/entities/notification_entity.dart';
import 'package:asemaa_elkoon/features/notifications/presentation/cubit/notification_state.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/utils/technician_orders_refresh_policy.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('shouldRefreshTechnicianOrdersFromNotifications', () {
    test('returns false when notification head is unchanged', () {
      final previous = NotificationState(
        notifications: [_notification(id: '1')],
      );
      final current = NotificationState(
        notifications: [_notification(id: '1')],
      );

      expect(
        shouldRefreshTechnicianOrdersFromNotifications(previous, current),
        isFalse,
      );
    });

    test('returns true when a new notification arrives', () {
      final previous = NotificationState(
        notifications: [_notification(id: '1')],
      );
      final current = NotificationState(
        notifications: [
          _notification(id: '2', orderId: 425),
          _notification(id: '1'),
        ],
      );

      expect(
        shouldRefreshTechnicianOrdersFromNotifications(previous, current),
        isTrue,
      );
    });

    test('returns false when a new notification has no order id', () {
      final previous = NotificationState(
        notifications: [_notification(id: '1', orderId: 425)],
      );
      final current = NotificationState(
        notifications: [
          _notification(id: '2'),
          _notification(id: '1', orderId: 425),
        ],
      );

      expect(
        shouldRefreshTechnicianOrdersFromNotifications(previous, current),
        isFalse,
      );
    });
  });
}

NotificationEntity _notification({required String id, int? orderId}) {
  return NotificationEntity(
    id: id,
    title: 'title',
    body: 'body',
    data: orderId == null ? const {} : {'order_id': orderId},
    isRead: false,
    createdAt: DateTime(2026, 5, 26),
  );
}
