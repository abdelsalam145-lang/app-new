import 'package:asemaa_elkoon/features/notifications/domain/entities/notification_entity.dart';

class NotificationDayGroup {
  final String label;
  final List<NotificationEntity> notifications;

  const NotificationDayGroup({
    required this.label,
    required this.notifications,
  });
}
