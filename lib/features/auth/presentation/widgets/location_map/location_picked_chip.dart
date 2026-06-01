import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:flutter/material.dart';

class LocationPickedChip extends StatelessWidget {
  final String address;
  final String label;
  final String changeLabel;
  final Color backgroundColor;
  final VoidCallback onClear;

  const LocationPickedChip({
    super.key,
    required this.address,
    required this.label,
    required this.changeLabel,
    required this.backgroundColor,
    required this.onClear,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: SizeConfig.w(14),
        vertical: SizeConfig.h(10),
      ),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(SizeConfig.w(12)),
        border: Border.all(
          color: AppColors.primaryColor.withValues(alpha: 0.18),
        ),
      ),
      child: Row(
        children: [
          Icon(
            Icons.location_on_rounded,
            size: SizeConfig.w(18),
            color: AppColors.primaryColor,
          ),
          SizedBox(width: SizeConfig.w(8)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: CustomFont.cairoMedium(
                    fontSize: SizeConfig.h(10),
                    color: AppColors.primaryColor,
                  ),
                ),
                Text(
                  address,
                  style: CustomFont.cairoRegular(
                    fontSize: SizeConfig.h(12),
                    color: Colors.black87,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          SizedBox(width: SizeConfig.w(8)),
          GestureDetector(
            onTap: onClear,
            child: Container(
              padding: EdgeInsets.symmetric(
                horizontal: SizeConfig.w(10),
                vertical: SizeConfig.h(4),
              ),
              decoration: BoxDecoration(
                color: AppColors.primaryColor,
                borderRadius: BorderRadius.circular(SizeConfig.w(8)),
              ),
              child: Text(
                changeLabel,
                style: CustomFont.cairoBold(
                  fontSize: SizeConfig.h(11),
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
