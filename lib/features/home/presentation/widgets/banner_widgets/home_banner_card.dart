import 'package:asemaa_elkoon/features/home/domain/entities/ad_entity.dart';
import 'package:asemaa_elkoon/features/home/presentation/widgets/banner_widgets/banner_carousal.dart';
import 'package:asemaa_elkoon/features/home/presentation/widgets/banner_widgets/banner_skeleton.dart';
import 'package:flutter/material.dart';

class HomeBannerSlider extends StatelessWidget {
  /// Null while loading from backend. Now accepts a List for the slider.
  final List<AdEntity>? banners;
  final Function(AdEntity)? onCtaTap;

  const HomeBannerSlider({super.key, this.banners, this.onCtaTap});

  @override
  Widget build(BuildContext context) {
    if (banners == null || banners!.isEmpty) return BannerSkeleton();

    return BannerCarouselContent(banners: banners!, onCtaTap: onCtaTap);
  }
}
