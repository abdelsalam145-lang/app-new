import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/features/notifications/domain/entities/notification_entity.dart';
import 'package:asemaa_elkoon/features/notifications/presentation/models/notification_day_group.dart';
import 'package:asemaa_elkoon/features/notifications/presentation/utils/notification_grouping.dart';
import 'package:asemaa_elkoon/features/notifications/presentation/widgets/notification_list_item.dart';
import 'package:asemaa_elkoon/features/notifications/presentation/widgets/notification_section_header.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';

class NotificationsGroupedList extends StatelessWidget {
  final List<NotificationEntity> notifications;
  final AppLocalizations localizations;
  final void Function(NotificationEntity notification) onNotificationTap;

  const NotificationsGroupedList({
    super.key,
    required this.notifications,
    required this.localizations,
    required this.onNotificationTap,
  });

  @override
  Widget build(BuildContext context) {
    final groupedNotifications = NotificationGrouping.groupByDay(
      notifications,
      localizations: localizations,
      localeName: Localizations.localeOf(context).languageCode,
    );
    final items = _buildItems(groupedNotifications);

    return ListView.builder(
      padding: EdgeInsets.only(bottom: SizeConfig.h(12)),
      itemCount: items.length,
      itemBuilder: (context, index) => items[index],
    );
  }

  List<Widget> _buildItems(List<NotificationDayGroup> groupedNotifications) {
    final items = <Widget>[];

    for (final group in groupedNotifications) {
      items.add(NotificationSectionHeader(label: group.label));
      for (final notification in group.notifications) {
        items.add(
          NotificationListItem(
            notification: notification,
            onTap: () => onNotificationTap(notification),
          ),
        );
      }
    }

    return List<Widget>.unmodifiable(items);
  }
}
