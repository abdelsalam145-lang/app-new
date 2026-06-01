import 'package:asemaa_elkoon/features/service_request/domain/entities/elevator_number_sanitizer.dart';
import 'package:asemaa_elkoon/core/helper/map_coordinate_utils.dart';

class CreateElevatorParams {
  final String city;
  final String elevatorNumber;
  final String? elevatorname;
  final String? district;
  final String? elevatorType;
  final String address;
  final String? officialNumber;
  final String? officialName;
  final double lat;
  final double lng;

  const CreateElevatorParams({
    required this.city,
    required this.elevatorNumber,
    this.elevatorname,
    this.district,
    required this.address,
    this.officialNumber,
    this.officialName,
    this.elevatorType,
    required this.lat,
    required this.lng,
  });

  List<String> get elevatorNumbersList =>
      ElevatorNumberSanitizer.fromRaw(elevatorNumber);

  bool get hasCoordinates => MapCoordinateUtils.hasUsableCoordinates(lat, lng);

  bool get hasAddress => address.trim().isNotEmpty;

  String get requiredFieldsLog => [
    'city=${_statusLabel(_hasText(city))}',
    'elevator_number=${_statusLabel(elevatorNumbersList.isNotEmpty)}(count=${elevatorNumbersList.length})',
    'location=${hasCoordinates
        ? 'provided'
        : hasAddress
        ? 'address_pending_geocode'
        : 'missing'}',
  ].join(', ');

  String get optionalFieldsLog => [
    'elevator_name=${_statusLabel(_hasText(elevatorname))}',
    'district=${_statusLabel(_hasText(district))}',
    'elevator_type=${_statusLabel(_hasText(elevatorType))}',
    'official_name=${_statusLabel(_hasText(officialName))}',
    'official_number=${_statusLabel(_hasText(officialNumber))}',
  ].join(', ');

  static bool _hasText(String? value) => value?.trim().isNotEmpty ?? false;

  static String _statusLabel(bool isPresent) =>
      isPresent ? 'provided' : 'missing';
}
