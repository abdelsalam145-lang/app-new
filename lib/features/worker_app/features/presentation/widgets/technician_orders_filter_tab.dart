import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:flutter/material.dart';

class TechnicianOrdersFilterTab extends StatelessWidget {
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  const TechnicianOrdersFilterTab({
    super.key,
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
          padding: EdgeInsets.symmetric(
            horizontal: SizeConfig.w(8),
            vertical: SizeConfig.h(10),
          ),
          decoration: BoxDecoration(
            color: isActive ? AppColors.primaryColor : Colors.transparent,
            borderRadius: BorderRadius.circular(SizeConfig.w(10)),
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: isActive
                ? CustomFont.cairoBold(
                    fontSize: SizeConfig.h(12),
                    color: Colors.white,
                  )
                : CustomFont.cairoMedium(
                    fontSize: SizeConfig.h(12),
                    color: AppColors.onBackgroundColor,
                  ),
          ),
        ),
      ),
    );
  }
}
