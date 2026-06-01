import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/features/order_details/presentation/widgets/order_details_section_card.dart';
import 'package:flutter/material.dart';

class OrderDetailsSkeleton extends StatefulWidget {
  const OrderDetailsSkeleton({super.key});

  @override
  State<OrderDetailsSkeleton> createState() => _OrderDetailsSkeletonState();
}

class _OrderDetailsSkeletonState extends State<OrderDetailsSkeleton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      child: CustomScrollView(
        physics: const NeverScrollableScrollPhysics(),
        slivers: [
          SliverPadding(
            padding: EdgeInsets.fromLTRB(
              SizeConfig.w(20),
              SizeConfig.h(12),
              SizeConfig.w(20),
              SizeConfig.h(28),
            ),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                const _StepperSkeleton(),
                const _SectionGap(),
                const _SectionDivider(),
                const _SectionGap(),
                const _HeaderSkeleton(),
                const _SectionGap(),
                const _SectionDivider(),
                const _SectionGap(),
                const _GridSkeleton(),
                const _SectionGap(),
                const _SectionDivider(),
                const _SectionGap(),
                const _LocationSkeleton(),
                const _SectionGap(),
                const _SectionDivider(),
                const _SectionGap(),
                const _GridSkeleton(),
                const _SectionGap(),
                const _SectionDivider(),
                const _SectionGap(),
                const _NotesSkeleton(),
                const _SectionGap(),
                const _SectionDivider(),
                const _SectionGap(),
                const _PhotosSkeleton(),
              ]),
            ),
          ),
        ],
      ),
      builder: (context, child) {
        return ShaderMask(
          blendMode: BlendMode.srcATop,
          shaderCallback: (bounds) {
            final value = _controller.value;
            return LinearGradient(
              begin: Alignment(-1.0 + (value * 2), 0),
              end: Alignment(1.0 + (value * 2), 0),
              colors: const [
                Color(0xFFF2F4F7),
                Color(0xFFF8FAFC),
                Color(0xFFF2F4F7),
              ],
              stops: const [0.2, 0.45, 0.7],
            ).createShader(bounds);
          },
          child: child,
        );
      },
    );
  }
}

class _StepperSkeleton extends StatelessWidget {
  const _StepperSkeleton();

  @override
  Widget build(BuildContext context) {
    return OrderDetailsSectionCard(
      child: Row(
        children: List.generate(
          4,
          (_) => Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: SizeConfig.w(6)),
              child: Column(
                children: [
                  const _SkeletonBox(
                    height: 22,
                    widthFactor: 0.28,
                    isCircle: true,
                  ),
                  SizedBox(height: SizeConfig.h(10)),
                  const _SkeletonBox(height: 12, widthFactor: 0.8),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _HeaderSkeleton extends StatelessWidget {
  const _HeaderSkeleton();

  @override
  Widget build(BuildContext context) {
    return OrderDetailsSectionCard(
      child: Row(
        children: [
          const _SkeletonBox(height: 60, width: 60, borderRadius: 18),
          SizedBox(width: SizeConfig.w(14)),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _SkeletonBox(height: 16, widthFactor: 0.5),
                _SkeletonGap(height: 10),
                _SkeletonBox(height: 13, widthFactor: 0.35),
              ],
            ),
          ),
          SizedBox(width: SizeConfig.w(12)),
          const _SkeletonBox(height: 32, width: 96, borderRadius: 999),
        ],
      ),
    );
  }
}

class _GridSkeleton extends StatelessWidget {
  const _GridSkeleton();

  @override
  Widget build(BuildContext context) {
    return OrderDetailsSectionCard(
      child: Row(
        children: [
          const Expanded(child: _GridCellSkeleton()),
          SizedBox(width: SizeConfig.w(14)),
          const Expanded(child: _GridCellSkeleton()),
          SizedBox(width: SizeConfig.w(14)),
          const Expanded(child: _GridCellSkeleton()),
        ],
      ),
    );
  }
}

class _GridCellSkeleton extends StatelessWidget {
  const _GridCellSkeleton();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _SkeletonBox(height: 11, widthFactor: 0.52),
        SizedBox(height: SizeConfig.h(10)),
        const _SkeletonBox(height: 14, widthFactor: 0.72),
      ],
    );
  }
}

class _LocationSkeleton extends StatelessWidget {
  const _LocationSkeleton();

  @override
  Widget build(BuildContext context) {
    return OrderDetailsSectionCard(
      child: Row(
        children: [
          const _SkeletonBox(height: 48, width: 48, borderRadius: 16),
          SizedBox(width: SizeConfig.w(14)),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _SkeletonBox(height: 14, widthFactor: 0.28),
                _SkeletonGap(height: 10),
                _SkeletonBox(height: 13, widthFactor: 0.7),
                _SkeletonGap(height: 8),
                _SkeletonBox(height: 13, widthFactor: 0.5),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _NotesSkeleton extends StatelessWidget {
  const _NotesSkeleton();

  @override
  Widget build(BuildContext context) {
    return OrderDetailsSectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _SkeletonBox(height: 16, widthFactor: 0.28),
          SizedBox(height: SizeConfig.h(14)),
          const _SkeletonBox(height: 12, widthFactor: 1),
          SizedBox(height: SizeConfig.h(10)),
          const _SkeletonBox(height: 12, widthFactor: 0.92),
          SizedBox(height: SizeConfig.h(10)),
          const _SkeletonBox(height: 12, widthFactor: 0.76),
        ],
      ),
    );
  }
}

class _PhotosSkeleton extends StatelessWidget {
  const _PhotosSkeleton();

  @override
  Widget build(BuildContext context) {
    return OrderDetailsSectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _SkeletonBox(height: 16, widthFactor: 0.34),
          SizedBox(height: SizeConfig.h(18)),
          const _SkeletonBox(height: 12, widthFactor: 0.16),
          SizedBox(height: SizeConfig.h(10)),
          const _SkeletonBox(height: 180, widthFactor: 1, borderRadius: 20),
          SizedBox(height: SizeConfig.h(18)),
          const _SkeletonBox(height: 12, widthFactor: 0.16),
          SizedBox(height: SizeConfig.h(10)),
          const _SkeletonBox(height: 180, widthFactor: 1, borderRadius: 20),
        ],
      ),
    );
  }
}

class _SkeletonBox extends StatelessWidget {
  final double height;
  final double? width;
  final double widthFactor;
  final double borderRadius;
  final bool isCircle;

  const _SkeletonBox({
    required this.height,
    this.width,
    this.widthFactor = 0.0,
    this.borderRadius = 12,
    this.isCircle = false,
  });

  @override
  Widget build(BuildContext context) {
    return FractionallySizedBox(
      widthFactor: width == null ? widthFactor : null,
      alignment: Alignment.centerRight,
      child: Container(
        width: width == null ? null : SizeConfig.w(width!),
        height: SizeConfig.h(height),
        decoration: BoxDecoration(
          color: const Color(0xFFF2F4F7),
          borderRadius: BorderRadius.circular(
            isCircle ? SizeConfig.h(height) / 2 : SizeConfig.w(borderRadius),
          ),
        ),
      ),
    );
  }
}

class _SkeletonGap extends StatelessWidget {
  final double height;

  const _SkeletonGap({required this.height});

  @override
  Widget build(BuildContext context) {
    return SizedBox(height: SizeConfig.h(height));
  }
}

class _SectionGap extends StatelessWidget {
  const _SectionGap();

  @override
  Widget build(BuildContext context) {
    return SizedBox(height: SizeConfig.h(18));
  }
}

class _SectionDivider extends StatelessWidget {
  const _SectionDivider();

  @override
  Widget build(BuildContext context) {
    return Divider(color: Colors.grey.shade200, height: 1);
  }
}
