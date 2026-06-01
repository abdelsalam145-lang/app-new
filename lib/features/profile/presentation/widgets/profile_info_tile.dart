import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/core/widgets/skeleton_box.dart';
import 'package:flutter/material.dart';

class ProfileInfoTile extends StatelessWidget {
  final IconData icon;
  final String? value;
  final bool showSkeleton;
  final TextDirection? textDirection;

  const ProfileInfoTile({
    super.key,
    required this.icon,
    required this.value,
    required this.showSkeleton,
    this.textDirection,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: SizeConfig.w(16),
        vertical: SizeConfig.h(14),
      ),
      decoration: BoxDecoration(
        color: const Color(0xFFF7F9FC),
        borderRadius: BorderRadius.circular(SizeConfig.w(12)),
        border: Border.all(color: const Color(0xFFE0E7EF)),
      ),
      child: Row(
        children: [
          Icon(icon, size: SizeConfig.w(20), color: AppColors.primaryColor),
          SizedBox(width: SizeConfig.w(12)),
          if (showSkeleton)
            SkeletonBox(width: SizeConfig.w(160), height: SizeConfig.h(16))
          else
            Expanded(
              child: Text(
                value ?? '',
                textDirection: textDirection,
                style: CustomFont.cairoRegular(
                  fontSize: SizeConfig.h(15),
                  color: Colors.black87,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
