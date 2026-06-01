import 'package:asemaa_elkoon/features/order_details/data/models/order_details_value_parser.dart';
import 'package:asemaa_elkoon/features/order_details/domain/entities/order_details_entity.dart';

class OrderUserModel extends OrderUserEntity {
  const OrderUserModel({
    required super.id,
    required super.name,
    required super.phone,
    required super.secondaryPhone,
    required super.city,
    required super.address,
  });

  factory OrderUserModel.fromJson(Map<String, dynamic> json) {
    return OrderUserModel(
      id: OrderDetailsValueParser.asInt(json['id']),
      name: OrderDetailsValueParser.asString(json['name']),
      phone: OrderDetailsValueParser.asString(json['phone']),
      secondaryPhone: OrderDetailsValueParser.nullableText(
        json['secondary_phone'],
      ),
      city: OrderDetailsValueParser.nullableText(json['city']),
      address: OrderDetailsValueParser.nullableText(json['address']),
    );
  }
}
