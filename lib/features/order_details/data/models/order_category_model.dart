import 'package:asemaa_elkoon/features/order_details/data/models/order_details_value_parser.dart';
import 'package:asemaa_elkoon/features/order_details/domain/entities/order_details_entity.dart';

class OrderCategoryModel extends OrderCategoryEntity {
  const OrderCategoryModel({
    required super.id,
    required super.name,
    required super.image,
  });

  factory OrderCategoryModel.fromJson(Map<String, dynamic> json) {
    return OrderCategoryModel(
      id: OrderDetailsValueParser.asInt(json['id']),
      name: OrderDetailsValueParser.asString(json['name']),
      image: OrderDetailsValueParser.nullableText(json['image']),
    );
  }
}
