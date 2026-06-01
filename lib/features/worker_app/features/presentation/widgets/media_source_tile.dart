import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:flutter/material.dart';

class MediaSourceTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const MediaSourceTile({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      leading: Icon(icon, color: AppColors.primaryColor),
      title: Text(
        label,
        style: CustomFont.cairoMedium(
          fontSize: SizeConfig.h(15),
          color: AppColors.onSurfaceColor,
        ),
      ),
      contentPadding: EdgeInsets.symmetric(horizontal: SizeConfig.w(4)),
    );
  }
}
