import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:flutter/material.dart';

class BannerSkeleton extends StatefulWidget {
  const BannerSkeleton({super.key});

  @override
  State<BannerSkeleton> createState() => BannerSkeletonState();
}

class BannerSkeletonState extends State<BannerSkeleton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _anim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    )..repeat(reverse: true);
    _anim = Tween<double>(
      begin: 0.4,
      end: 0.7,
    ).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _anim,
      builder: (context, animation) => Container(
        height: SizeConfig.h(190),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(SizeConfig.w(20)),
          color: Colors.blue.withValues(alpha: _anim.value * 0.3),
        ),
      ),
    );
  }
}

// ── Carousel Logic & Indicators ───────────────────────────────────────────────
