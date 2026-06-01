import 'package:flutter/material.dart';
import '../../../../../core/constants/theme/custom_colors.dart';
import '../../../../../core/constants/theme/custom_font.dart';
import '../../../../../core/helper/size_helper.dart';

class EmptyElevatorsPlaceholder extends StatelessWidget {
  final String message;

  const EmptyElevatorsPlaceholder({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(SizeConfig.h(20)),
      decoration: BoxDecoration(
        color: AppColors.primaryColor.withValues(alpha: 0.02),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppColors.primaryColor.withValues(alpha: 0.15),
        ),
      ),
      child: Text(
        message,
        style: CustomFont.cairoRegular(
          fontSize: SizeConfig.h(14),
          color: Colors.grey.shade600,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}
