import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:flutter/material.dart';

class NotificationSectionHeader extends StatelessWidget {
  final String label;

  const NotificationSectionHeader({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: SizeConfig.w(20),
        vertical: SizeConfig.h(12),
      ),
      child: Row(
        children: [
          Expanded(
            child: Divider(color: AppColors.cardBorderColor, thickness: 1),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: SizeConfig.w(12)),
            child: Text(
              label,
              style: CustomFont.cairoMedium(
                fontSize: SizeConfig.h(13),
                color: AppColors.mutedTextColor,
              ),
            ),
          ),
          Expanded(
            child: Divider(color: AppColors.cardBorderColor, thickness: 1),
          ),
        ],
      ),
    );
  }
}
