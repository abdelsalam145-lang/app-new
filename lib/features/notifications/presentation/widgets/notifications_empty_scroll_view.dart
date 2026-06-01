import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/features/notifications/presentation/widgets/notifications_empty_state.dart';
import 'package:flutter/material.dart';

class NotificationsEmptyScrollView extends StatelessWidget {
  const NotificationsEmptyScrollView({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      children: [
        SizedBox(
          height: SizeConfig.h(420),
          child: const NotificationsEmptyState(),
        ),
      ],
    );
  }
}
