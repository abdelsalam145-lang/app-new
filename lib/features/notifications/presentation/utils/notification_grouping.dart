import 'package:asemaa_elkoon/features/notifications/domain/entities/notification_entity.dart';
import 'package:asemaa_elkoon/features/notifications/presentation/models/notification_day_group.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:intl/intl.dart';

class NotificationGrouping {
  const NotificationGrouping._();

  static List<NotificationDayGroup> groupByDay(
    List<NotificationEntity> notifications, {
    required AppLocalizations localizations,
    required String localeName,
  }) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));

    final groupedNotifications = <String, List<NotificationEntity>>{};
    final orderedLabels = <String>[];

    for (final notification in notifications) {
      final day = DateTime(
        notification.createdAt.year,
        notification.createdAt.month,
        notification.createdAt.day,
      );
      final label = _resolveLabel(
        day,
        createdAt: notification.createdAt,
        today: today,
        yesterday: yesterday,
        localizations: localizations,
        localeName: localeName,
      );

      if (!groupedNotifications.containsKey(label)) {
        groupedNotifications[label] = <NotificationEntity>[];
        orderedLabels.add(label);
      }

      groupedNotifications[label]!.add(notification);
    }

    return List<NotificationDayGroup>.unmodifiable(
      orderedLabels.map(
        (label) => NotificationDayGroup(
          label: label,
          notifications: List<NotificationEntity>.unmodifiable(
            groupedNotifications[label]!,
          ),
        ),
      ),
    );
  }

  static String _resolveLabel(
    DateTime day, {
    required DateTime createdAt,
    required DateTime today,
    required DateTime yesterday,
    required AppLocalizations localizations,
    required String localeName,
  }) {
    if (day == today) return localizations.notification_today;
    if (day == yesterday) return localizations.notification_yesterday;
    return DateFormat('d MMM', localeName).format(createdAt);
  }
}
