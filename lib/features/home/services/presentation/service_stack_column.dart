import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/features/home/domain/entities/category_entity.dart';
import 'package:asemaa_elkoon/features/home/services/presentation/service_card.dart';
import 'package:flutter/material.dart';

class ServiceStackColumn extends StatelessWidget {
  final CategoryEntity top;
  final CategoryEntity? bottom;
  final int topIndex;
  final int? bottomIndex;
  final double smallCardHeight;
  final double gap;

  const ServiceStackColumn({
    super.key,
    required this.top,
    required this.topIndex,
    required this.smallCardHeight,
    required this.gap,
    this.bottom,
    this.bottomIndex,
  });

  @override
  Widget build(BuildContext context) {
    final cardHeight = SizeConfig.h(smallCardHeight);
    final verticalGap = SizeConfig.h(gap);

    return Column(
      children: [
        ServiceCard(category: top, index: topIndex, height: cardHeight),
        SizedBox(height: verticalGap),
        if (bottom != null)
          ServiceCard(
            category: bottom!,
            index: bottomIndex!,
            height: cardHeight,
          )
        else
          SizedBox(height: cardHeight),
      ],
    );
  }
}
