import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/features/settings/presentation/models/settings_content_type.dart';
import 'package:asemaa_elkoon/features/settings/presentation/utils/settings_content_formatter.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';

class SettingsContentBody extends StatelessWidget {
  final String content;
  final SettingsContentType type;

  const SettingsContentBody({
    super.key,
    required this.content,
    required this.type,
  });

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final sections = SettingsContentFormatter.sectionsFrom(content);

    return Container(
      padding: EdgeInsets.all(SizeConfig.w(20)),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(SizeConfig.w(24)),
        border: Border.all(color: AppColors.cardBorderColor),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                type.icon,
                color: AppColors.primaryColor,
                size: SizeConfig.w(22),
              ),
              SizedBox(width: SizeConfig.w(10)),
              Expanded(
                child: Text(
                  type.title(loc),
                  style: CustomFont.cairoSemiBold(
                    fontSize: SizeConfig.h(16),
                    color: AppColors.onSurfaceColor,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: SizeConfig.h(14)),
          Divider(color: AppColors.cardBorderColor, height: 1, thickness: 1),
          SizedBox(height: SizeConfig.h(16)),
          for (int index = 0; index < sections.length; index++) ...[
            _ContentSection(text: sections[index]),
            if (index != sections.length - 1)
              SizedBox(height: SizeConfig.h(14)),
          ],
        ],
      ),
    );
  }
}

class _ContentSection extends StatelessWidget {
  final String text;

  const _ContentSection({required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(SizeConfig.w(16)),
      decoration: BoxDecoration(
        color: AppColors.primaryColor.withValues(alpha: 0.04),
        borderRadius: BorderRadius.circular(SizeConfig.w(18)),
      ),
      child: SelectableText(
        text,
        style: CustomFont.cairoRegular(
          fontSize: SizeConfig.h(14),
          color: AppColors.onSurfaceColor,
        ).copyWith(height: 1.7),
      ),
    );
  }
}
