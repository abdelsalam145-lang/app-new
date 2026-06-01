import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:flutter/material.dart';

class CustomerInfoSectionLabel extends StatelessWidget {
  final String label;

  const CustomerInfoSectionLabel({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Divider(color: Colors.grey.shade200, height: 1)),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: SizeConfig.w(10)),
          child: Text(
            label,
            style: CustomFont.cairoMedium(
              fontSize: SizeConfig.h(12),
              color: AppColors.mutedTextColor,
            ),
          ),
        ),
        Expanded(child: Divider(color: Colors.grey.shade200, height: 1)),
      ],
    );
  }
}
