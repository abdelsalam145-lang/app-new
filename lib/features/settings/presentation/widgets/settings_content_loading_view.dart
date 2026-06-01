import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:flutter/material.dart';

class SettingsContentLoadingView extends StatelessWidget {
  const SettingsContentLoadingView({super.key});

  @override
  Widget build(BuildContext context) {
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
        children: [
          const CircularProgressIndicator(color: AppColors.primaryColor),
          SizedBox(height: SizeConfig.h(20)),
          const _SkeletonLine(widthFactor: 0.88),
          SizedBox(height: SizeConfig.h(12)),
          const _SkeletonLine(widthFactor: 1),
          SizedBox(height: SizeConfig.h(12)),
          const _SkeletonLine(widthFactor: 0.72),
        ],
      ),
    );
  }
}

class _SkeletonLine extends StatelessWidget {
  final double widthFactor;

  const _SkeletonLine({required this.widthFactor});

  @override
  Widget build(BuildContext context) {
    return FractionallySizedBox(
      widthFactor: widthFactor,
      child: Container(
        height: SizeConfig.h(14),
        decoration: BoxDecoration(
          color: AppColors.secondaryColor.withValues(alpha: 0.5),
          borderRadius: BorderRadius.circular(SizeConfig.w(999)),
        ),
      ),
    );
  }
}
