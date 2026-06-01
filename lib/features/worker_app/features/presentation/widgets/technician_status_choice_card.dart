import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class TechnicianStatusChoiceCard extends StatelessWidget {
  final String label;
  final String iconPath;
  final Color accentColor;
  final bool isSelected;
  final VoidCallback onTap;

  const TechnicianStatusChoiceCard({
    super.key,
    required this.label,
    required this.iconPath,
    required this.accentColor,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(SizeConfig.w(18)),
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          padding: EdgeInsets.symmetric(
            horizontal: SizeConfig.w(16),
            vertical: SizeConfig.h(14),
          ),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(SizeConfig.w(18)),
            border: Border.all(
              color: isSelected ? accentColor : AppColors.cardBorderColor,
              width: isSelected ? 1.4 : 1.0,
            ),
          ),
          child: Row(
            children: [
              Container(
                width: SizeConfig.w(42),
                height: SizeConfig.w(42),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: SvgPicture.asset(
                    iconPath,
                    width: SizeConfig.w(18),
                    height: SizeConfig.w(18),
                    colorFilter: ColorFilter.mode(accentColor, BlendMode.srcIn),
                  ),
                ),
              ),
              SizedBox(width: SizeConfig.w(12)),
              Expanded(
                child: Text(
                  label,
                  style:
                      (isSelected
                              ? CustomFont.cairoBold(
                                  fontSize: SizeConfig.h(14),
                                  color: AppColors.onSurfaceColor,
                                )
                              : CustomFont.cairoMedium(
                                  fontSize: SizeConfig.h(14),
                                  color: AppColors.onSurfaceColor,
                                ))
                          .copyWith(height: 1.1),
                ),
              ),
              AnimatedContainer(
                duration: const Duration(milliseconds: 220),
                width: SizeConfig.w(24),
                height: SizeConfig.w(24),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isSelected ? accentColor : Colors.transparent,
                  border: Border.all(
                    color: isSelected ? accentColor : AppColors.dividerColor,
                    width: 1.2,
                  ),
                ),
                child: isSelected
                    ? Icon(
                        CupertinoIcons.check_mark,
                        size: SizeConfig.w(13),
                        color: Colors.white,
                      )
                    : null,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
