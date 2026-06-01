import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:flutter/material.dart';

import '../../domain/entities/onboarding_page_entity.dart';

class OnboardingPageWidget extends StatelessWidget {
  final OnboardingPageEntity page;

  const OnboardingPageWidget({super.key, required this.page});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: Image.asset(
            page.imagePath,
            fit: BoxFit.contain,
            alignment: page.imageAlignment,
            errorBuilder: (context, error, stack) => const Center(
              child: Icon(Icons.image_outlined, size: 80, color: Colors.grey),
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: SizeConfig.w(28),
            vertical: SizeConfig.h(16),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                page.title,
                textAlign: TextAlign.center,
                style: CustomFont.cairoBold(
                  fontSize: SizeConfig.h(24),
                  color: AppColors.onBackgroundColor,
                ),
              ),
              SizedBox(height: SizeConfig.h(12)),
              Text(
                page.subtitle,
                textAlign: TextAlign.center,
                style: CustomFont.cairoRegular(
                  fontSize: SizeConfig.h(16),
                  color: AppColors.onBackgroundColor,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
