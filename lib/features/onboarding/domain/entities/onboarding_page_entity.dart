import 'package:flutter/painting.dart';

class OnboardingPageEntity {
  final String imagePath;
  final String title;
  final String subtitle;
  final Alignment imageAlignment;

  const OnboardingPageEntity({
    required this.imagePath,
    required this.title,
    required this.subtitle,
    this.imageAlignment = Alignment.center,
  });
}
