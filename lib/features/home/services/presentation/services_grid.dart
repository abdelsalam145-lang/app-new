import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/features/home/domain/entities/category_entity.dart';
import 'package:asemaa_elkoon/features/home/services/presentation/services_grid_shimmer.dart';
import 'package:asemaa_elkoon/features/home/services/presentation/service_card.dart';
import 'package:flutter/material.dart';

class ServicesGrid extends StatelessWidget {
  final List<CategoryEntity>? categories;
  final void Function(CategoryEntity)? onCategoryTap;

  const ServicesGrid({super.key, this.categories, this.onCategoryTap});

  @override
  Widget build(BuildContext context) {
    final double spacing = SizeConfig.w(10);

    if (categories == null) {
      return ServicesGridShimmer(spacing: spacing);
    }

    if (categories!.isEmpty) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: EdgeInsets.only(top: SizeConfig.h(18)),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: categories!.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: spacing,
          mainAxisSpacing: spacing,
          childAspectRatio: 0.82,
        ),
        itemBuilder: (context, index) {
          final category = categories![index];
          return GestureDetector(
            onTap: () => onCategoryTap?.call(category),
            child: ServiceCard(category: category, index: index),
          );
        },
      ),
    );
  }
}
