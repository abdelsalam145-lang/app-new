import 'package:asemaa_elkoon/features/home/domain/entities/ad_entity.dart';
import 'package:asemaa_elkoon/features/home/domain/entities/category_entity.dart';
import 'package:asemaa_elkoon/features/home/domain/entities/order_entity.dart';

class HomeDataEntity {
  final List<AdEntity> ads;
  final List<CategoryEntity> categories;
  final List<OrderEntity> orders;

  const HomeDataEntity({
    required this.ads,
    required this.categories,
    required this.orders,
  });
}
