import 'package:asemaa_elkoon/features/notifications/domain/entities/notification_entity.dart';
import 'package:asemaa_elkoon/features/notifications/presentation/utils/notification_grouping.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations_en.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';

void main() {
  group('NotificationGrouping', () {
    setUpAll(() async {
      await initializeDateFormatting('en');
    });

    test('groups notifications by today, yesterday, and older dates', () {
      final now = DateTime.now();
      final todayNotification = _notification(id: 'today', createdAt: now);
      final yesterdayNotification = _notification(
        id: 'yesterday',
        createdAt: now.subtract(const Duration(days: 1)),
      );
      final olderNotification = _notification(
        id: 'older',
        createdAt: DateTime(now.year, 1, 10, 10),
      );

      final groups = NotificationGrouping.groupByDay(
        [todayNotification, yesterdayNotification, olderNotification],
        localizations: AppLocalizationsEn(),
        localeName: 'en',
      );

      expect(groups, hasLength(3));
      expect(groups[0].label, 'Today');
      expect(groups[0].notifications.single.id, 'today');
      expect(groups[1].label, 'Yesterday');
      expect(groups[1].notifications.single.id, 'yesterday');
      expect(groups[2].label, '10 Jan');
      expect(groups[2].notifications.single.id, 'older');
    });
  });
}

NotificationEntity _notification({
  required String id,
  required DateTime createdAt,
}) {
  return NotificationEntity(
    id: id,
    title: 'Title $id',
    body: 'Body $id',
    data: const {},
    isRead: false,
    createdAt: createdAt,
  );
}
