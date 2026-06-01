import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/features/notifications/domain/entities/notification_entity.dart';
import 'package:asemaa_elkoon/features/notifications/presentation/widgets/notification_icon_chip.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';

class NotificationListItem extends StatelessWidget {
  final NotificationEntity notification;
  final VoidCallback onTap;

  const NotificationListItem({
    super.key,
    required this.notification,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final unread = !notification.isRead;

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: SizeConfig.w(16),
        vertical: SizeConfig.h(4),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(SizeConfig.w(12)),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(SizeConfig.w(12)),
            border: Border.all(
              color: unread
                  ? AppColors.primaryColor.withValues(alpha: 0.15)
                  : AppColors.cardBorderColor,
            ),
          ),
          padding: EdgeInsets.all(SizeConfig.w(12)),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              NotificationIconChip(notification: notification),
              SizedBox(width: SizeConfig.w(12)),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      notification.title,
                      style: unread
                          ? CustomFont.cairoBold(
                              fontSize: SizeConfig.h(14),
                              color: AppColors.onSurfaceColor,
                            )
                          : CustomFont.cairoMedium(
                              fontSize: SizeConfig.h(14),
                              color: AppColors.onSurfaceColor,
                            ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    if (notification.body.isNotEmpty) ...[
                      SizedBox(height: SizeConfig.h(2)),
                      Text(
                        notification.body,
                        style: CustomFont.cairoRegular(
                          fontSize: SizeConfig.h(12),
                          color: AppColors.mutedTextColor,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                    SizedBox(height: SizeConfig.h(6)),
                    Row(
                      children: [
                        if (unread) ...[
                          _NewBadge(label: loc.notification_new_badge),
                          SizedBox(width: SizeConfig.w(8)),
                        ],
                        const Spacer(),
                        Text(
                          _formatTime(loc, notification.createdAt),
                          style: CustomFont.cairoRegular(
                            fontSize: SizeConfig.h(11),
                            color: AppColors.mutedTextColor,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _formatTime(AppLocalizations loc, DateTime createdAt) {
    final diff = DateTime.now().difference(createdAt);
    if (diff.inMinutes < 1) return loc.time_just_now;
    if (diff.inHours < 1) return loc.time_minutes_ago(diff.inMinutes);
    if (diff.inDays < 1) return loc.time_hours_ago(diff.inHours);
    return loc.time_days_ago(diff.inDays);
  }
}

class _NewBadge extends StatelessWidget {
  final String label;
  const _NewBadge({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: SizeConfig.w(8),
        vertical: SizeConfig.h(2),
      ),
      decoration: BoxDecoration(
        color: AppColors.primaryColor.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(SizeConfig.w(20)),
      ),
      child: Text(
        label,
        style: CustomFont.cairoBold(
          fontSize: SizeConfig.h(10),
          color: AppColors.primaryColor,
        ),
      ),
    );
  }
}

class _UnreadDot extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: SizeConfig.h(4)),
      child: Container(
        width: SizeConfig.w(8),
        height: SizeConfig.w(8),
        decoration: const BoxDecoration(
          color: AppColors.primaryColor,
          shape: BoxShape.circle,
        ),
      ),
    );
  }
}
