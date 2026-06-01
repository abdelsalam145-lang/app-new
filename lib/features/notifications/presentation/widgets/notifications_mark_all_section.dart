import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/features/notifications/presentation/widgets/notification_mark_all_row.dart';
import 'package:flutter/material.dart';

class NotificationsMarkAllSection extends StatelessWidget {
  final VoidCallback onTap;

  const NotificationsMarkAllSection({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        NotificationMarkAllRow(onTap: onTap),
        const Divider(height: 1, color: AppColors.cardBorderColor),
      ],
    );
  }
}
