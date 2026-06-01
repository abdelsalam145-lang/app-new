import 'package:asemaa_elkoon/features/service_request/domain/entities/elevator_entity.dart';
import 'package:asemaa_elkoon/features/service_request/presentation/cubit/service_request_state.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ServiceRequestState.copyWith', () {
    test('precomputes filtered elevators for the selected city', () {
      final state = const ServiceRequestState.initial().copyWith(
        elevators: [
          _elevator(id: 1, city: 'Jeddah', hasActiveElevator: false),
          _elevator(id: 3, city: 'Jeddah', hasActiveElevator: true),
          _elevator(id: 2, city: 'Makkah', hasActiveElevator: true),
        ],
        selectedCity: 'Jeddah',
      );

      expect(state.filteredElevators.map((item) => item.id), [3, 1]);
    });

    test('recomputes filtered elevators when city changes', () {
      final initial = const ServiceRequestState.initial().copyWith(
        elevators: [
          _elevator(id: 1, city: 'Jeddah'),
          _elevator(id: 2, city: 'Makkah'),
        ],
        selectedCity: 'Jeddah',
      );

      final updated = initial.copyWith(selectedCity: 'Makkah');

      expect(updated.filteredElevators.map((item) => item.id), [2]);
    });
  });
}

ElevatorEntity _elevator({
  required int id,
  required String city,
  bool hasActiveElevator = true,
  bool isActive = true,
}) {
  return ElevatorEntity(
    id: id,
    elevatorNumbers: ['E$id'],
    elevatorname: 'Elevator $id',
    district: 'District $id',
    elevatorType: 'Type $id',
    address: 'Address $id',
    lat: 0,
    lng: 0,
    officialNumber: null,
    officialName: null,
    city: city,
    isSubscribed: false,
    hasActiveElevator: hasActiveElevator,
    isActive: isActive,
  );
}
