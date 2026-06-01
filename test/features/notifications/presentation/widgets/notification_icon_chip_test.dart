import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/features/notifications/domain/entities/notification_entity.dart';
import 'package:asemaa_elkoon/features/notifications/presentation/widgets/notification_icon_chip.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('NotificationIconChip', () {
    testWidgets('uses assigned icon for explicit assign_technician type', (
      tester,
    ) async {
      await tester.pumpWidget(
        _host(_notification(data: const {'type': 'assign_technician'})),
      );

      expect(find.byIcon(Icons.person_add_alt_1_rounded), findsOneWidget);
    });

    testWidgets('uses assigned icon for notification_type alias', (
      tester,
    ) async {
      await tester.pumpWidget(
        _host(
          _notification(data: const {'notification_type': 'assign-technician'}),
        ),
      );

      expect(find.byIcon(Icons.person_add_alt_1_rounded), findsOneWidget);
    });
  });
}

Widget _host(NotificationEntity notification) {
  return MaterialApp(
    home: Builder(
      builder: (context) {
        SizeConfig.init(context);
        return Scaffold(
          body: Center(child: NotificationIconChip(notification: notification)),
        );
      },
    ),
  );
}

NotificationEntity _notification({Map<String, dynamic> data = const {}}) {
  return NotificationEntity(
    id: 'notif-1',
    title: 'Order update',
    body: 'Body',
    data: data,
    isRead: false,
    createdAt: DateTime(2026, 5, 20, 10),
  );
}
