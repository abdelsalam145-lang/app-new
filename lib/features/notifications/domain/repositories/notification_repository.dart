import 'package:asemaa_elkoon/features/notifications/domain/entities/notification_entity.dart';

abstract class NotificationRepository {
  List<NotificationEntity> getNotifications();
  int getUnreadCount();
  Stream<List<NotificationEntity>> get notificationsStream;

  /// Background/foreground-opened notification taps (not terminated-state taps).
  Stream<Map<String, dynamic>> get tapPayloads;

  /// Returns the notification data payload from a terminated-state tap and
  /// clears it so subsequent calls return null. Must be called once in
  /// NotificationCubit.init().
  Map<String, dynamic>? consumeInitialTapPayload();

  Future<void> reloadLocalNotifications();
  Future<void> refreshNotifications();
  void addNotification(NotificationEntity notification);
  void markAsRead(String id);
  void markAllAsRead();
}
