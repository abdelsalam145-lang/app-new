import 'package:asemaa_elkoon/features/service_request/domain/entities/create_elevator_params.dart';

final class ElevatorRequestMapper {
  const ElevatorRequestMapper._();

  static Map<String, dynamic> toRequestBody(CreateElevatorParams params) {
    return {
      'city': params.city,
      'elevator_number': params.elevatorNumbersList,
      'elevator_name': params.elevatorname,
      if (params.district != null && params.district!.isNotEmpty)
        'district': params.district,
      if (params.elevatorType != null && params.elevatorType!.isNotEmpty)
        'elevator_type': params.elevatorType,
      'address': params.address,
      'lat': params.lat,
      'lng': params.lng,
      'long': params.lng,
      if (params.officialName != null && params.officialName!.isNotEmpty)
        'official_name': params.officialName,
      if (params.officialNumber != null && params.officialNumber!.isNotEmpty)
        'official_number': params.officialNumber,
    };
  }
}
