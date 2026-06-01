import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:flutter/material.dart';

class TechnicianOrdersEmptyState extends StatelessWidget {
  final String message;

  const TechnicianOrdersEmptyState({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.inbox_outlined,
            size: SizeConfig.w(56),
            color: AppColors.mutedTextColor.withValues(alpha: 0.5),
          ),
          SizedBox(height: SizeConfig.h(12)),
          Text(
            message,
            style: CustomFont.cairoRegular(
              fontSize: SizeConfig.h(14),
              color: AppColors.mutedTextColor,
            ),
          ),
        ],
      ),
    );
  }
}
