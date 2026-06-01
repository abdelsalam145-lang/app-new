import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:flutter/material.dart';

class NotificationsFooter extends StatelessWidget {
  final String label;

  const NotificationsFooter({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: SizeConfig.h(12)),
      child: Text(
        label,
        style: CustomFont.cairoRegular(
          fontSize: SizeConfig.h(12),
          color: AppColors.mutedTextColor,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}
