import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:flutter/material.dart';

class OrderDetailsSectionTitle extends StatelessWidget {
  final String title;
  final Color color;

  const OrderDetailsSectionTitle({
    super.key,
    required this.title,
    this.color = AppColors.primaryColor,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: CustomFont.cairoBold(fontSize: SizeConfig.h(16), color: color),
    );
  }
}
