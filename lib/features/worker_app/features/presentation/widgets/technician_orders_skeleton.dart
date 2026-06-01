import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/core/widgets/skeleton_box.dart';
import 'package:flutter/material.dart';

class TechnicianOrdersSkeleton extends StatelessWidget {
  const TechnicianOrdersSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.symmetric(
        horizontal: SizeConfig.w(20),
        vertical: SizeConfig.h(8),
      ),
      itemCount: 3,
      separatorBuilder: (_, _) => SizedBox(height: SizeConfig.h(12)),
      itemBuilder: (_, _) => const _CardSkeleton(),
    );
  }
}

class _CardSkeleton extends StatelessWidget {
  const _CardSkeleton();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(SizeConfig.w(16)),
        border: Border.all(color: AppColors.cardBorderColor),
      ),
      padding: EdgeInsets.all(SizeConfig.w(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SkeletonBox(width: SizeConfig.w(80), height: SizeConfig.h(12)),
              SkeletonBox(
                width: SizeConfig.w(72),
                height: SizeConfig.h(22),
                borderRadius: SizeConfig.w(999),
              ),
            ],
          ),
          SizedBox(height: SizeConfig.h(12)),
          SkeletonBox(width: double.infinity, height: SizeConfig.h(16)),
          SizedBox(height: SizeConfig.h(6)),
          SkeletonBox(width: SizeConfig.w(180), height: SizeConfig.h(14)),
          SizedBox(height: SizeConfig.h(14)),
          Row(
            children: [
              SkeletonBox(
                width: SizeConfig.w(88),
                height: SizeConfig.h(46),
                borderRadius: SizeConfig.w(10),
              ),
              SizedBox(width: SizeConfig.w(8)),
              SkeletonBox(
                width: SizeConfig.w(88),
                height: SizeConfig.h(46),
                borderRadius: SizeConfig.w(10),
              ),
              SizedBox(width: SizeConfig.w(8)),
              SkeletonBox(
                width: SizeConfig.w(88),
                height: SizeConfig.h(46),
                borderRadius: SizeConfig.w(10),
              ),
            ],
          ),
          SizedBox(height: SizeConfig.h(12)),
          SkeletonBox(width: SizeConfig.w(160), height: SizeConfig.h(12)),
          SizedBox(height: SizeConfig.h(14)),
          const Divider(height: 1, color: AppColors.dividerColor),
          SizedBox(height: SizeConfig.h(12)),
          SkeletonBox(width: SizeConfig.w(140), height: SizeConfig.h(12)),
          SizedBox(height: SizeConfig.h(12)),
          SkeletonBox(
            width: double.infinity,
            height: SizeConfig.h(46),
            borderRadius: SizeConfig.w(12),
          ),
        ],
      ),
    );
  }
}
