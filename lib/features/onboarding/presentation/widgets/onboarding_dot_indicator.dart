import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:flutter/material.dart';

class OnboardingDotIndicator extends StatelessWidget {
  final bool active;

  const OnboardingDotIndicator({super.key, required this.active});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),

      curve: Curves.fastOutSlowIn,

      margin: EdgeInsets.symmetric(horizontal: SizeConfig.w(4)),

      width: active ? SizeConfig.w(28) : SizeConfig.w(8),
      height: SizeConfig.h(8),
      decoration: BoxDecoration(
        color: active
            ? AppColors.primaryColor
            : Colors.grey.withValues(alpha: 0.3),

        borderRadius: BorderRadius.circular(50),

        boxShadow: active
            ? [
                BoxShadow(
                  color: AppColors.primaryColor.withValues(alpha: 0.4),
                  blurRadius: 8,
                  spreadRadius: 1,
                  offset: const Offset(0, 2),
                ),
              ]
            : [], // No shadow when inactive
      ),
    );
  }
}
