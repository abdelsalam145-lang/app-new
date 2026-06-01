import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:flutter/material.dart';

class SettingsTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final Color? iconColor;
  final Color? titleColor;
  final Widget? trailing;
  final VoidCallback? onTap;
  final bool showDivider;

  const SettingsTile({
    super.key,
    required this.icon,
    required this.title,
    this.iconColor,
    this.titleColor,
    this.trailing,
    this.onTap,
    this.showDivider = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        InkWell(
          onTap: onTap,
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: SizeConfig.w(16),
              vertical: SizeConfig.h(15),
            ),
            child: Row(
              children: [
                Icon(
                  icon,
                  size: SizeConfig.w(22),
                  color: iconColor ?? AppColors.primaryColor,
                ),
                SizedBox(width: SizeConfig.w(12)),
                Expanded(
                  child: Text(
                    title,
                    style: CustomFont.cairoMedium(
                      fontSize: SizeConfig.h(15),
                      color: titleColor ?? AppColors.onSurfaceColor,
                    ),
                  ),
                ),
                ?trailing,
              ],
            ),
          ),
        ),
        if (showDivider)
          Divider(
            height: 1,
            thickness: 1,
            indent: SizeConfig.w(50),
            color: AppColors.cardBorderColor,
          ),
      ],
    );
  }
}
