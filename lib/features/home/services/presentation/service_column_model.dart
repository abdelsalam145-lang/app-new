import 'package:asemaa_elkoon/features/home/domain/entities/category_entity.dart';

enum ServiceColumnType { tall, stacked }

class ServiceColumnModel {
  final ServiceColumnType type;
  final CategoryEntity top;
  final CategoryEntity? bottom;
  final int topIndex;
  final int? bottomIndex;

  const ServiceColumnModel._({
    required this.type,
    required this.top,
    required this.topIndex,
    this.bottom,
    this.bottomIndex,
  });

  factory ServiceColumnModel.tall({
    required CategoryEntity category,
    required int index,
  }) {
    return ServiceColumnModel._(
      type: ServiceColumnType.tall,
      top: category,
      topIndex: index,
    );
  }

  factory ServiceColumnModel.stacked({
    required CategoryEntity top,
    required int topIndex,
    CategoryEntity? bottom,
    int? bottomIndex,
  }) {
    return ServiceColumnModel._(
      type: ServiceColumnType.stacked,
      top: top,
      topIndex: topIndex,
      bottom: bottom,
      bottomIndex: bottomIndex,
    );
  }
}
