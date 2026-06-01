import 'package:asemaa_elkoon/features/order_details/data/models/order_details_value_parser.dart';
import 'package:asemaa_elkoon/features/order_details/domain/entities/order_details_entity.dart';

class OrderElevatorModel extends OrderElevatorEntity {
  const OrderElevatorModel({
    required super.id,
    required super.userId,
    required super.elevatorNumbers,
    required super.name,
    required super.elevatorType,
    required super.district,
    required super.location,
    required super.officialNumber,
    required super.officialName,
    required super.address,
    required super.isSubscribed,
    required super.paymentPlan,
    required super.city,
    required super.startDate,
    required super.endDate,
    required super.isPaid,
    required super.isActive,
    required super.hasActiveElevator,
    required super.lat,
    required super.lng,
  });

  OrderElevatorModel copyWith({
    int? id,
    int? userId,
    List<String>? elevatorNumbers,
    String? name,
    String? elevatorType,
    String? district,
    String? location,
    String? officialNumber,
    String? officialName,
    String? address,
    int? isSubscribed,
    String? paymentPlan,
    String? city,
    DateTime? startDate,
    DateTime? endDate,
    bool? isPaid,
    int? isActive,
    int? hasActiveElevator,
    double? lat,
    double? lng,
  }) {
    return OrderElevatorModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      elevatorNumbers: elevatorNumbers ?? this.elevatorNumbers,
      name: name ?? this.name,
      elevatorType: elevatorType ?? this.elevatorType,
      district: district ?? this.district,
      location: location ?? this.location,
      officialNumber: officialNumber ?? this.officialNumber,
      officialName: officialName ?? this.officialName,
      address: address ?? this.address,
      isSubscribed: isSubscribed ?? this.isSubscribed,
      paymentPlan: paymentPlan ?? this.paymentPlan,
      city: city ?? this.city,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      isPaid: isPaid ?? this.isPaid,
      isActive: isActive ?? this.isActive,
      hasActiveElevator: hasActiveElevator ?? this.hasActiveElevator,
      lat: lat ?? this.lat,
      lng: lng ?? this.lng,
    );
  }

  factory OrderElevatorModel.fromJson(Map<String, dynamic> json) {
    final location = OrderDetailsValueParser.nullableText(json['location']);
    final elevatorNumbers = OrderDetailsValueParser.parseElevatorNumbers(
      json['elevator_number'] ?? json['elevator_numbers'],
    );
    final parts = (location ?? '').split(',');
    final locationLat = OrderDetailsValueParser.asDouble(
      parts.isNotEmpty ? parts[0].trim() : null,
    );
    final locationLng = OrderDetailsValueParser.asDouble(
      parts.length > 1 ? parts[1].trim() : null,
    );

    return OrderElevatorModel(
      id: OrderDetailsValueParser.asInt(json['id']),
      userId: OrderDetailsValueParser.asInt(json['user_id']),
      elevatorNumbers: elevatorNumbers,
      name: OrderDetailsValueParser.nullableText(json['elevator_name']) ?? '',
      elevatorType: OrderDetailsValueParser.nullableText(json['elevator_type']),
      district: OrderDetailsValueParser.nullableText(json['district']),
      location: location,
      officialNumber: OrderDetailsValueParser.nullableText(
        json['official_number'],
      ),
      officialName: OrderDetailsValueParser.nullableText(json['official_name']),
      address: OrderDetailsValueParser.nullableText(json['address']),
      isSubscribed: OrderDetailsValueParser.asInt(json['is_subscribed']),
      paymentPlan: OrderDetailsValueParser.nullableText(json['payment_plan']),
      city: OrderDetailsValueParser.nullableText(json['city']),
      startDate: OrderDetailsValueParser.parseDate(json['start_date']),
      endDate: OrderDetailsValueParser.parseDate(json['end_date']),
      isPaid: OrderDetailsValueParser.asBool(json['is_paid']),
      isActive: OrderDetailsValueParser.asInt(json['is_active']),
      hasActiveElevator: OrderDetailsValueParser.asInt(
        json['has_active_elevator'],
      ),
      lat:
          OrderDetailsValueParser.asDouble(json['lat'] ?? json['latitude']) ??
          locationLat,
      lng:
          OrderDetailsValueParser.asDouble(
            json['lng'] ?? json['long'] ?? json['longitude'],
          ) ??
          locationLng,
    );
  }
}
