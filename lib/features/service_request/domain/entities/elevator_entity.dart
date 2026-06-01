import 'package:equatable/equatable.dart';

import 'package:asemaa_elkoon/core/helper/map_coordinate_utils.dart';

import 'elevator_number_sanitizer.dart';

class ElevatorEntity extends Equatable {
  final int? id;
  final List<String> elevatorNumbers;
  final String? elevatorname;
  final String? district;
  final String? elevatorType;
  final String address;
  final double lat;
  final double lng;
  final String? officialNumber;
  final String? officialName;
  final String? city;

  final bool isSubscribed;
  final bool hasActiveElevator;
  final bool isActive;

  final String? paymentPlan;
  final DateTime? startDate;
  final DateTime? endDate;
  final DateTime? maintenanceDate;

  const ElevatorEntity({
    this.id,
    this.elevatorNumbers = const [],
    this.elevatorname,
    this.district,
    this.elevatorType,
    required this.address,
    required this.lat,
    required this.lng,
    this.officialNumber,
    this.officialName,
    this.city,

    required this.isSubscribed,
    // required this.isPaid,
    required this.isActive,
    required this.hasActiveElevator,
    this.paymentPlan,
    this.startDate,
    this.endDate,
    this.maintenanceDate,
  });

  List<String> get sanitizedElevatorNumbers =>
      ElevatorNumberSanitizer.sanitize(elevatorNumbers);

  String? get primaryElevatorNumber =>
      sanitizedElevatorNumbers.isEmpty ? null : sanitizedElevatorNumbers.first;

  bool get hasMultipleElevatorNumbers => sanitizedElevatorNumbers.length > 1;

  String get elevatorNumbersLabel => sanitizedElevatorNumbers.join(', ');

  bool get hasCoordinates => MapCoordinateUtils.hasUsableCoordinates(lat, lng);

  bool get hasAddress => address.trim().isNotEmpty;

  String get resolvedName {
    final candidates = [elevatorname, district, primaryElevatorNumber, city];
    for (final c in candidates) {
      final v = c?.trim() ?? '';
      if (v.isNotEmpty) return v;
    }
    return '-';
  }

  String? get normalizedCity {
    final trimmed = city?.trim() ?? '';
    return trimmed.isEmpty ? null : trimmed;
  }

  ElevatorEntity copyWith({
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
    bool? hasActiveElevator,
    bool? isActive,
    String? paymentPlan,
    DateTime? startDate,
    DateTime? endDate,
    DateTime? maintenanceDate,
  }) {
    return ElevatorEntity(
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
      hasActiveElevator: hasActiveElevator ?? this.hasActiveElevator,
      isActive: isActive ?? this.isActive,
      paymentPlan: paymentPlan ?? this.paymentPlan,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      maintenanceDate: maintenanceDate ?? this.maintenanceDate,
    );
  }

  @override
  List<Object?> get props => [
    id,
    elevatorNumbers,
    elevatorname,
    district,
    elevatorType,
    address,
    lat,
    lng,
    officialNumber,
    officialName,
    city,
    isSubscribed,
    hasActiveElevator,
    isActive,
    paymentPlan,
    startDate,
    endDate,
    maintenanceDate,
  ];
}
