import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';

class NotificationMarkAllRow extends StatelessWidget {
  final VoidCallback onTap;

  const NotificationMarkAllRow({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: SizeConfig.w(20),
          vertical: SizeConfig.h(14),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.done_all_rounded,
              size: SizeConfig.w(18),
              color: AppColors.primaryColor,
            ),
            SizedBox(width: SizeConfig.w(6)),
            Text(
              loc.notification_mark_all_read,
              style: CustomFont.cairoBold(
                fontSize: SizeConfig.h(13),
                color: AppColors.primaryColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
