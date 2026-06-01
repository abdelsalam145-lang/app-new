import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';

class NotificationsHeader extends StatelessWidget {
  final int unreadCount;
  final AppLocalizations localizations;
  final bool showBackButton;

  const NotificationsHeader({
    super.key,
    required this.unreadCount,
    required this.localizations,
    this.showBackButton = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        SizeConfig.w(20),
        SizeConfig.h(16),
        SizeConfig.w(20),
        SizeConfig.h(12),
      ),
      child: Row(
        children: [
          if (showBackButton)
            IconButton(
              onPressed: () => Navigator.of(context).pop(),
              icon: const Icon(Icons.arrow_back_ios_new_rounded),
              color: AppColors.primaryColor,
              padding: EdgeInsets.zero,
              constraints: BoxConstraints(
                minWidth: SizeConfig.w(32),
                minHeight: SizeConfig.h(32),
              ),
            ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  localizations.nav_notifications,
                  style: CustomFont.cairoBold(
                    fontSize: SizeConfig.h(20),
                    color: AppColors.primaryColor,
                  ),
                ),
                if (unreadCount > 0) ...[
                  SizedBox(height: SizeConfig.h(2)),
                  Text(
                    localizations.notification_new_count(unreadCount),
                    style: CustomFont.cairoRegular(
                      fontSize: SizeConfig.h(13),
                      color: AppColors.mutedTextColor,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
