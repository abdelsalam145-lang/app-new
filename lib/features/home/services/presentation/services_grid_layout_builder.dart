import 'package:asemaa_elkoon/features/home/domain/entities/category_entity.dart';
import 'package:asemaa_elkoon/features/home/services/presentation/service_column_model.dart';

class ServicesGridLayoutBuilder {
  const ServicesGridLayoutBuilder();

  List<ServiceColumnModel> build(List<CategoryEntity> categories) {
    if (categories.isEmpty) return [];

    final List<ServiceColumnModel> columns = [
      ServiceColumnModel.tall(category: categories.first, index: 0),
    ];

    final remaining = categories.length - 1;
    if (remaining <= 0) return columns;

    final leftTopIndex = 1;
    final rightTopIndex = 2;
    final leftBottomIndex = 3;
    final rightBottomIndex = 4;

    if (leftTopIndex < categories.length) {
      columns.add(
        ServiceColumnModel.stacked(
          top: categories[leftTopIndex],
          topIndex: leftTopIndex,
          bottom: leftBottomIndex < categories.length
              ? categories[leftBottomIndex]
              : null,
          bottomIndex: leftBottomIndex < categories.length
              ? leftBottomIndex
              : null,
        ),
      );
    }

    if (rightTopIndex < categories.length) {
      columns.add(
        ServiceColumnModel.stacked(
          top: categories[rightTopIndex],
          topIndex: rightTopIndex,
          bottom: rightBottomIndex < categories.length
              ? categories[rightBottomIndex]
              : null,
          bottomIndex: rightBottomIndex < categories.length
              ? rightBottomIndex
              : null,
        ),
      );
    }

    return columns;
  }
}
