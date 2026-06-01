import 'package:asemaa_elkoon/features/order_details/data/models/order_details_value_parser.dart';
import 'package:asemaa_elkoon/features/order_details/domain/entities/order_details_entity.dart';

class OrderPersonModel extends OrderPersonEntity {
  const OrderPersonModel({
    required super.id,
    required super.name,
    required super.phone,
    super.imageUrl,
  });

  factory OrderPersonModel.fromJson(Map<String, dynamic> json) {
    return OrderPersonModel(
      id: OrderDetailsValueParser.asInt(json['id']),
      name: OrderDetailsValueParser.nullableText(json['name']),
      phone: OrderDetailsValueParser.nullableText(json['phone']),
      imageUrl: _firstNonEmpty([
        json['image'],
        json['avatar'],
        json['avatar_url'],
        json['image_url'],
      ]),
    );
  }

  static String? _firstNonEmpty(Iterable<dynamic> values) {
    for (final value in values) {
      final text = value?.toString().trim() ?? '';
      if (text.isNotEmpty) return text;
    }
    return null;
  }
}
