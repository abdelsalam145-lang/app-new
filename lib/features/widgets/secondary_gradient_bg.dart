import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:flutter/material.dart';

class SecondaryGradient extends StatelessWidget {
  const SecondaryGradient({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: Container(
        decoration: BoxDecoration(gradient: AppColors.primaryGradient),
      ),
    );
  }
}
