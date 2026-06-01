import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart'; // <-- Add this import
import '../../../../../core/constants/theme/custom_colors.dart';
import '../../../../../core/constants/theme/custom_font.dart';
import '../../../../../core/helper/size_helper.dart';

class SectionHeader extends StatelessWidget {
  final String title;
  final String? subtitle;
  final IconData? icon; // For standard Material icons
  final String? svgIcon; // <-- For your custom SVG

  const SectionHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.icon,
    this.svgIcon, // <-- Add to constructor
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Check if SVG is provided first
            if (svgIcon != null) ...[
              SvgPicture.asset(
                svgIcon!,
                width: SizeConfig.h(20),
                height: SizeConfig.h(20),
                // This applies your primary color to the SVG
                //   colorFilter: const ColorFilter.mode(AppColors.primaryColor, BlendMode.srcIn),
              ),
              SizedBox(width: SizeConfig.w(8)),
            ]
            // Fallback to standard Icon if SVG is not provided
            else if (icon != null) ...[
              Icon(icon, size: SizeConfig.h(20), color: AppColors.primaryColor),
              SizedBox(width: SizeConfig.w(8)),
            ],

            Expanded(
              child: Text(
                title,
                style: CustomFont.cairoBold(
                  fontSize: SizeConfig.h(16),
                  color: AppColors.primaryColor,
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: SizeConfig.h(4)),
        if (subtitle != null)
          Text(
            subtitle!,
            style: CustomFont.cairoRegular(
              fontSize: SizeConfig.h(13),
              color: Colors.grey.shade600,
            ),
          ),
        SizedBox(height: SizeConfig.h(4)),
      ],
    );
  }
}
