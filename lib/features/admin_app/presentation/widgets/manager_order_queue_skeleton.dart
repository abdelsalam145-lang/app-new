import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/core/widgets/skeleton_box.dart';
import 'package:flutter/material.dart';

class ManagerOrderQueueSkeleton extends StatelessWidget {
  const ManagerOrderQueueSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: EdgeInsets.symmetric(
        horizontal: SizeConfig.w(20),
        vertical: SizeConfig.h(16),
      ),
      itemCount: 3,
      separatorBuilder: (_, _) => SizedBox(height: SizeConfig.h(12)),
      itemBuilder: (_, _) => Container(
        padding: EdgeInsets.all(SizeConfig.w(16)),
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.cardBorderColor),
          borderRadius: BorderRadius.circular(SizeConfig.w(16)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SkeletonBox(width: SizeConfig.w(60), height: SizeConfig.h(12)),
                SkeletonBox(
                  width: SizeConfig.w(50),
                  height: SizeConfig.h(20),
                  borderRadius: SizeConfig.w(10),
                ),
              ],
            ),
            SizedBox(height: SizeConfig.h(10)),
            SkeletonBox(width: SizeConfig.w(200), height: SizeConfig.h(18)),
            SizedBox(height: SizeConfig.h(8)),
            SkeletonBox(width: SizeConfig.w(140), height: SizeConfig.h(13)),
            SizedBox(height: SizeConfig.h(6)),
            SkeletonBox(width: SizeConfig.w(160), height: SizeConfig.h(13)),
            SizedBox(height: SizeConfig.h(12)),
            const Divider(height: 1, color: AppColors.dividerColor),
            SizedBox(height: SizeConfig.h(12)),
            SkeletonBox(width: SizeConfig.w(180), height: SizeConfig.h(13)),
            SizedBox(height: SizeConfig.h(16)),
            Row(
              children: [
                Expanded(
                  child: SkeletonBox(
                    width: double.infinity,
                    height: SizeConfig.h(44),
                    borderRadius: SizeConfig.w(12),
                  ),
                ),
                SizedBox(width: SizeConfig.w(10)),
                Expanded(
                  child: SkeletonBox(
                    width: double.infinity,
                    height: SizeConfig.h(44),
                    borderRadius: SizeConfig.w(12),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
