import 'package:asemaa_elkoon/core/constants/custom_images.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class NotificationsEmptyState extends StatelessWidget {
  const NotificationsEmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: SizeConfig.w(40)),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(
              Images.notificationsActive,
              width: SizeConfig.w(72),
              height: SizeConfig.w(72),
              colorFilter: ColorFilter.mode(
                AppColors.primaryColor.withValues(alpha: 0.25),
                BlendMode.srcIn,
              ),
            ),
            SizedBox(height: SizeConfig.h(20)),
            Text(
              loc.notification_empty_title,
              style: CustomFont.cairoBold(
                fontSize: SizeConfig.h(16),
                color: AppColors.onSurfaceColor,
              ),
            ),
            SizedBox(height: SizeConfig.h(8)),
            Text(
              loc.notification_empty_subtitle,
              textAlign: TextAlign.center,
              style: CustomFont.cairoRegular(
                fontSize: SizeConfig.h(13),
                color: AppColors.mutedTextColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
