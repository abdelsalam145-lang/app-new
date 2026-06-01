import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:flutter/material.dart';

class OrderDetailsTapHint extends StatelessWidget {
  final String label;

  const OrderDetailsTapHint({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          Icons.touch_app_rounded,
          size: SizeConfig.w(13),
          color: AppColors.mutedTextColor,
        ),
        SizedBox(width: SizeConfig.w(4)),
        Text(
          label,
          style: CustomFont.cairoRegular(
            fontSize: SizeConfig.h(11),
            color: AppColors.mutedTextColor,
          ),
        ),
      ],
    );
  }
}
