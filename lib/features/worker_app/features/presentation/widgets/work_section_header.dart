import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class WorkSectionHeader extends StatelessWidget {
  final String title;
  final String iconPath;

  const WorkSectionHeader({
    super.key,
    required this.title,
    required this.iconPath,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: SizeConfig.w(44),
          height: SizeConfig.w(44),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(SizeConfig.w(14)),
            border: Border.all(color: AppColors.dividerColor),
          ),
          child: Center(
            child: SvgPicture.asset(
              iconPath,
              width: SizeConfig.w(19),
              height: SizeConfig.w(19),
              colorFilter: const ColorFilter.mode(
                AppColors.primaryColor,
                BlendMode.srcIn,
              ),
            ),
          ),
        ),
        SizedBox(width: SizeConfig.w(12)),
        Expanded(
          child: Text(
            title,
            style: CustomFont.cairoBold(
              fontSize: SizeConfig.h(16),
              color: AppColors.onSurfaceColor,
            ).copyWith(height: 1.1),
          ),
        ),
      ],
    );
  }
}
