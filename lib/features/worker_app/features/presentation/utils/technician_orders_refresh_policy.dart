import 'package:asemaa_elkoon/features/notifications/presentation/cubit/notification_state.dart';
import 'package:asemaa_elkoon/features/notifications/presentation/utils/notification_order_refresh_policy.dart';

bool shouldRefreshTechnicianOrdersFromNotifications(
  NotificationState previous,
  NotificationState current,
) => shouldRefreshOrdersFromNotifications(previous, current);
