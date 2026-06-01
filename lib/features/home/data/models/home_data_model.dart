import 'package:asemaa_elkoon/features/home/data/models/ad_model.dart';
import 'package:asemaa_elkoon/features/home/data/models/category_model.dart';
import 'package:asemaa_elkoon/features/home/data/models/order_model.dart';
import 'package:asemaa_elkoon/features/home/domain/entities/home_data_entity.dart';

class HomeDataModel extends HomeDataEntity {
  const HomeDataModel({
    required super.ads,
    required super.categories,
    required super.orders,
  });

  factory HomeDataModel.fromJson(Map<String, dynamic> json) {
    final data = json['data'] as Map<String, dynamic>? ?? json;
    final categories = (data['categories'] as List<dynamic>? ?? [])
        .map((e) => CategoryModel.fromJson(e as Map<String, dynamic>))
        .toList();
    final ordersRaw = (data['orders'] as List<dynamic>? ?? []);

    return HomeDataModel(
      ads: (data['ads'] as List<dynamic>? ?? [])
          .map((e) => AdModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      categories: categories,
      orders: ordersRaw
          .map((e) => e as Map<String, dynamic>)
          .map(
            (orderJson) => OrderModel.fromJson(
              orderJson,
              fallbackCategoryImage: _fallbackCategoryImage(
                orderJson,
                categories,
              ),
            ),
          )
          .toList(),
    );
  }

  static String? _fallbackCategoryImage(
    Map<String, dynamic> orderJson,
    List<CategoryModel> categories,
  ) {
    final categoryRaw = orderJson['category'];
    final orderCategoryId =
        (orderJson['category_id'] as num?)?.toInt() ??
        (categoryRaw is Map<String, dynamic>
            ? (categoryRaw['id'] as num?)?.toInt()
            : null);

    if (orderCategoryId != null) {
      for (final category in categories) {
        if (category.id == orderCategoryId) {
          final image = category.image?.trim() ?? '';
          if (image.isNotEmpty) return image;
        }
      }
    }

    final orderCategoryName =
        (categoryRaw is Map<String, dynamic>
                ? categoryRaw['name']
                : categoryRaw)
            ?.toString()
            .trim()
            .toLowerCase() ??
        '';
    if (orderCategoryName.isEmpty) return null;

    for (final category in categories) {
      if (category.name.trim().toLowerCase() == orderCategoryName) {
        final image = category.image?.trim() ?? '';
        if (image.isNotEmpty) return image;
      }
    }

    return null;
  }
}
