import 'package:flutter/material.dart';
import '../../../../core/constants/theme/custom_colors.dart';
import '../../../../core/constants/theme/custom_font.dart';
import '../../../../core/helper/size_helper.dart';

class PremiumMaintenanceBadge extends StatelessWidget {
  final String text;

  const PremiumMaintenanceBadge({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: SizeConfig.w(8),
        vertical: SizeConfig.h(4),
      ),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.primaryColor, Color(0xFF2A2A2A)],
        ),
        borderRadius: BorderRadius.circular(6),
        // Luxury gold border
        border: Border.all(
          color: AppColors.secondaryColor.withValues(alpha: 0.8),
          width: 1,
        ),
        // Subtle gold glow
        boxShadow: [
          BoxShadow(
            color: AppColors.secondaryColor.withValues(alpha: 0.15),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.workspace_premium_outlined, // Premium Icon
            color: AppColors.secondaryColor, // Gold
            size: SizeConfig.h(12),
          ),
          SizedBox(width: SizeConfig.w(4)),
          Text(
            text,
            style: CustomFont.cairoBold(
              fontSize: SizeConfig.h(11),
              color: AppColors.secondaryColor, // Gold Text
            ),
          ),
        ],
      ),
    );
  }
}
