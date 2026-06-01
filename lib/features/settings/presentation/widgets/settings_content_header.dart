import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/features/settings/presentation/models/settings_content_type.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';

class SettingsContentHeader extends StatelessWidget {
  final SettingsContentType type;

  const SettingsContentHeader({super.key, required this.type});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return Container(
      padding: EdgeInsets.all(SizeConfig.w(20)),
      decoration: BoxDecoration(
        color: AppColors.babyblue.withValues(alpha: 0.55),
        borderRadius: BorderRadius.circular(SizeConfig.w(24)),
        border: Border.all(
          color: AppColors.primaryColor.withValues(alpha: 0.12),
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryColor.withValues(alpha: 0.05),
            blurRadius: 18,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: SizeConfig.w(52),
                height: SizeConfig.w(52),
                decoration: const BoxDecoration(
                  color: AppColors.primaryColor,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  type.icon,
                  color: Colors.white,
                  size: SizeConfig.w(24),
                ),
              ),
              SizedBox(width: SizeConfig.w(14)),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      loc.nav_settings,
                      style: CustomFont.cairoMedium(
                        fontSize: SizeConfig.h(12),
                        color: AppColors.primaryColor,
                      ),
                    ),
                    SizedBox(height: SizeConfig.h(2)),
                    Text(
                      type.title(loc),
                      style: CustomFont.cairoBold(
                        fontSize: SizeConfig.h(21),
                        color: AppColors.onSurfaceColor,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: SizeConfig.h(18)),
          Container(
            width: SizeConfig.w(64),
            height: SizeConfig.h(4),
            decoration: BoxDecoration(
              color: AppColors.primaryColor,
              borderRadius: BorderRadius.circular(SizeConfig.w(999)),
            ),
          ),
        ],
      ),
    );
  }
}
