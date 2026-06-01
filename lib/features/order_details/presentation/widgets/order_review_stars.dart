import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:flutter/material.dart';

class OrderReviewStars extends StatelessWidget {
  final int rating;
  final int maxStars;
  final double? size;
  final bool readOnly;
  final ValueChanged<int>? onChanged;

  const OrderReviewStars({
    super.key,
    required this.rating,
    this.maxStars = 5,
    this.size,
    this.readOnly = true,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final iconSize = size ?? SizeConfig.w(32);

    return Wrap(
      spacing: SizeConfig.w(8),
      children: List.generate(maxStars, (index) {
        final value = index + 1;
        final isSelected = value <= rating;
        final icon = Icon(
          isSelected ? Icons.star_rounded : Icons.star_border_rounded,
          color: isSelected
              ? const Color(0xFFF7B500)
              : AppColors.cardBorderColor,
          size: iconSize,
        );

        if (readOnly || onChanged == null) {
          return icon;
        }

        return InkWell(
          borderRadius: BorderRadius.circular(SizeConfig.w(18)),
          onTap: () => onChanged!(value),
          child: Padding(padding: EdgeInsets.all(SizeConfig.w(2)), child: icon),
        );
      }),
    );
  }
}
