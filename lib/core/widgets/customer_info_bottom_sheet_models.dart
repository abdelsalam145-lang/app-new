import 'package:asemaa_elkoon/core/helper/map_coordinate_utils.dart';

class CustomerElevatorDetails {
  final List<String> elevatorNumbers;
  final String? name;
  final String? type;
  final String? city;
  final String? district;
  final String? responsiblePerson;
  final String? responsiblePhone;
  final String? address;
  final double? lat;
  final double? lng;
  final String? paymentPlan;
  final DateTime? subscriptionStart;
  final DateTime? subscriptionEnd;
  final bool isSubscribed;

  const CustomerElevatorDetails({
    this.elevatorNumbers = const [],
    this.name,
    this.type,
    this.city,
    this.district,
    this.responsiblePerson,
    this.responsiblePhone,
    this.address,
    this.lat,
    this.lng,
    this.paymentPlan,
    this.subscriptionStart,
    this.subscriptionEnd,
    this.isSubscribed = false,
  });

  bool get hasCoordinates => MapCoordinateUtils.hasUsableCoordinates(lat, lng);

  bool get canOpenInMaps =>
      hasCoordinates || MapCoordinateUtils.normalizedAddress(address) != null;

  String get elevatorNumbersLabel => elevatorNumbers.join(', ');

  bool get hasContent =>
      elevatorNumbers.isNotEmpty ||
      _hasText(name) ||
      _hasText(type) ||
      _hasText(city) ||
      _hasText(district) ||
      _hasText(responsiblePerson) ||
      _hasText(responsiblePhone) ||
      _hasText(address) ||
      _hasText(paymentPlan) ||
      subscriptionStart != null ||
      subscriptionEnd != null ||
      hasCoordinates;

  static bool _hasText(String? value) => value?.trim().isNotEmpty ?? false;
}
