import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:flutter/material.dart';

class DataTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String? text;
  final TextDirection? textDirection;
  final Widget? child;
  final Color? iconColor;
  final Color? textColor;

  const DataTile({
    super.key,
    required this.icon,
    required this.label,
    this.text,
    this.textDirection,
    this.child,
    this.iconColor,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: SizeConfig.w(28),
          height: SizeConfig.w(28),
          decoration: BoxDecoration(
            color: AppColors.primaryColor.withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            icon,
            size: 15,
            color: iconColor ?? AppColors.primaryColor,
          ),
        ),
        SizedBox(width: SizeConfig.w(10)),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: CustomFont.cairoMedium(
                  fontSize: SizeConfig.h(10),
                  color: AppColors.mutedTextColor,
                ).copyWith(letterSpacing: 0.1),
              ),
              SizedBox(height: SizeConfig.h(2)),
              child ??
                  Text(
                    text ?? '',
                    textDirection: textDirection,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: CustomFont.cairoSemiBold(
                      fontSize: SizeConfig.h(13),
                      color: textColor ?? Colors.black,
                    ),
                  ),
            ],
          ),
        ),
      ],
    );
  }
}
