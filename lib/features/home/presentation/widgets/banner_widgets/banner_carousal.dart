import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/features/home/domain/entities/ad_entity.dart';
import 'package:asemaa_elkoon/features/home/presentation/widgets/banner_widgets/banner_item.dart';
import 'package:flutter/material.dart';

class BannerCarouselContent extends StatefulWidget {
  final List<AdEntity> banners;
  final Function(AdEntity)? onCtaTap;

  const BannerCarouselContent({
    super.key,
    required this.banners,
    this.onCtaTap,
  });

  @override
  State<BannerCarouselContent> createState() => _BannerCarouselContentState();
}

class _BannerCarouselContentState extends State<BannerCarouselContent> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // The Slider
        SizedBox(
          height: SizeConfig.h(190),
          child: PageView.builder(
            controller: _pageController,
            onPageChanged: (index) {
              setState(() {
                _currentPage = index;
              });
            },
            itemCount: widget.banners.length,
            itemBuilder: (context, index) {
              return BannerItem(
                banner: widget.banners[index],
                onCtaTap: widget.onCtaTap != null
                    ? () => widget.onCtaTap!(widget.banners[index])
                    : null,
              );
            },
          ),
        ),

        SizedBox(height: SizeConfig.h(12)), // Spacing between card and dots
        // Modern Expanding Dot Indicators
        if (widget.banners.length > 1)
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              widget.banners.length,
              (index) => AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                margin: EdgeInsets.symmetric(horizontal: SizeConfig.w(4)),
                height: SizeConfig.h(6),
                width: _currentPage == index
                    ? SizeConfig.w(24)
                    : SizeConfig.w(8),
                decoration: BoxDecoration(
                  color: _currentPage == index
                      ? const Color(0xFF033f99)
                      : Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(SizeConfig.w(4)),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

// ── Single Card UI (Your Existing Design) ─────────────────────────────────────
