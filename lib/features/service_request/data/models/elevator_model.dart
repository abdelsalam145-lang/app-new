import 'package:asemaa_elkoon/features/service_request/data/models/elevator_request_mapper.dart';
import 'package:asemaa_elkoon/features/service_request/data/models/elevator_value_parser.dart';
import 'package:asemaa_elkoon/features/service_request/domain/entities/create_elevator_params.dart';
import 'package:asemaa_elkoon/features/service_request/domain/entities/elevator_entity.dart';

class ElevatorModel extends ElevatorEntity {
  const ElevatorModel({
    super.id,
    super.elevatorNumbers,
    super.elevatorname,
    super.district,
    super.elevatorType,
    required super.address,
    required super.lat,
    required super.lng,
    super.officialNumber,
    super.officialName,
    super.city,
    required super.isSubscribed,
    required super.isActive,
    required super.hasActiveElevator,
    super.paymentPlan,
    super.startDate,
    super.endDate,
    super.maintenanceDate,
  });

  @override
  ElevatorModel copyWith({
    int? id,
    List<String>? elevatorNumbers,
    String? elevatorname,
    String? district,
    String? elevatorType,
    String? address,
    double? lat,
    double? lng,
    String? officialNumber,
    String? officialName,
    String? city,
    bool? isSubscribed,
    bool? isActive,
    String? paymentPlan,
    DateTime? startDate,
    DateTime? endDate,
    bool? hasActiveElevator,
    DateTime? maintenanceDate,
  }) {
    return ElevatorModel(
      id: id ?? this.id,
      elevatorNumbers: elevatorNumbers ?? this.elevatorNumbers,
      elevatorname: elevatorname ?? this.elevatorname,
      district: district ?? this.district,
      elevatorType: elevatorType ?? this.elevatorType,
      address: address ?? this.address,
      lat: lat ?? this.lat,
      lng: lng ?? this.lng,
      officialNumber: officialNumber ?? this.officialNumber,
      officialName: officialName ?? this.officialName,
      city: city ?? this.city,
      isSubscribed: isSubscribed ?? this.isSubscribed,
      isActive: isActive ?? this.isActive,
      paymentPlan: paymentPlan ?? this.paymentPlan,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      hasActiveElevator: hasActiveElevator ?? this.hasActiveElevator,
      maintenanceDate: maintenanceDate ?? this.maintenanceDate,
    );
  }

  factory ElevatorModel.fromJson(Map<String, dynamic> json) {
    final data = json['data'] as Map<String, dynamic>? ?? json;
    final parsedData = ElevatorValueParser.asMap(data);
    final payload = parsedData.isNotEmpty ? parsedData : json;

    final location =
        ElevatorValueParser.nullableText(payload['location']) ?? '';
    final parts = location.split(',');
    final locationLat = ElevatorValueParser.asDouble(
      parts.isNotEmpty ? parts[0].trim() : null,
    );
    final locationLng = ElevatorValueParser.asDouble(
      parts.length > 1 ? parts[1].trim() : null,
    );
    final lat =
        ElevatorValueParser.asDouble(payload['lat'] ?? payload['latitude']) ??
        locationLat ??
        0.0;
    final lng =
        ElevatorValueParser.asDouble(
          payload['lng'] ?? payload['long'] ?? payload['longitude'],
        ) ??
        locationLng ??
        0.0;

    return ElevatorModel(
      id: ElevatorValueParser.asInt(payload['id']),
      elevatorNumbers: ElevatorValueParser.parseElevatorNumbers(
        payload['elevator_number'] ?? payload['elevator_numbers'],
      ),
      elevatorname: ElevatorValueParser.nullableText(payload['elevator_name']),
      district: ElevatorValueParser.nullableText(payload['district']),
      elevatorType: ElevatorValueParser.nullableText(payload['elevator_type']),
      address: ElevatorValueParser.nullableText(payload['address']) ?? '',
      lat: lat,
      lng: lng,
      officialNumber: ElevatorValueParser.nullableText(
        payload['official_number'],
      ),
      officialName: ElevatorValueParser.nullableText(payload['official_name']),
      city: ElevatorValueParser.nullableText(payload['city']),
      isSubscribed: ElevatorValueParser.asBool(payload['is_subscribed']),
      isActive: ElevatorValueParser.asBool(payload['is_active']),
      hasActiveElevator: ElevatorValueParser.asBool(
        payload['has_active_elevator'],
      ),
      paymentPlan: ElevatorValueParser.nullableText(payload['payment_plan']),
      startDate: ElevatorValueParser.parseDate(payload['start_date']),
      endDate: ElevatorValueParser.parseDate(payload['end_date']),
      maintenanceDate: ElevatorValueParser.parseDate(
        payload['maintenance_date'],
      ),
    );
  }

  static Map<String, dynamic> buildRequestBody(CreateElevatorParams params) {
    return ElevatorRequestMapper.toRequestBody(params);
  }
}
