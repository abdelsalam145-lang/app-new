import 'package:asemaa_elkoon/features/notifications/presentation/cubit/notification_state.dart';
import 'package:asemaa_elkoon/features/notifications/presentation/utils/notification_payload_reader.dart';

bool shouldRefreshOrdersFromNotifications(
  NotificationState previous,
  NotificationState current,
) {
  final previousLatestId = previous.notifications.isEmpty
      ? null
      : previous.notifications.first.id;
  final currentLatest = current.notifications.isEmpty
      ? null
      : current.notifications.first;
  final currentLatestId = currentLatest?.id;

  if (previous.notifications.length == current.notifications.length &&
      previousLatestId == currentLatestId) {
    return false;
  }

  if (currentLatest == null) return false;
  return NotificationPayloadReader.orderId(currentLatest.data) != null;
}
