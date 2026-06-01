import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:flutter/material.dart';

class TopGradientBackground extends StatelessWidget {
  final double? height;

  const TopGradientBackground({super.key, this.height});

  @override
  Widget build(BuildContext context) {
    final effectiveHeight = height ?? SizeConfig.h(406);

    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      height: effectiveHeight,
      child: Container(
        decoration: BoxDecoration(gradient: AppColors.primaryGradient),
      ),
    );
  }
}
