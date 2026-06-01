import 'package:asemaa_elkoon/features/service_request/domain/entities/elevator_entity.dart';
import 'package:asemaa_elkoon/features/service_request/domain/entities/elevator_display_sorter.dart';
import 'package:equatable/equatable.dart';

enum ServiceRequestOperation {
  loadElevators,
  createElevator,
  updateElevator,
  submitRequest,
}

class ServiceRequestState extends Equatable {
  final List<ElevatorEntity> elevators;
  final List<ElevatorEntity> filteredElevators;
  final String? selectedCity;
  final ElevatorEntity? selectedElevator;
  final String? selectedElevatorNumber;
  final bool isLoading;
  final bool hasLoadedOnce;
  final bool isSavingElevator;
  final bool isSubmittingRequest;

  const ServiceRequestState({
    this.elevators = const [],
    this.filteredElevators = const [],
    this.selectedCity,
    this.selectedElevator,
    this.selectedElevatorNumber,
    this.isLoading = false,
    this.hasLoadedOnce = false,
    this.isSavingElevator = false,
    this.isSubmittingRequest = false,
  });

  const ServiceRequestState.initial() : this();

  static List<ElevatorEntity> buildFilteredElevators(
    List<ElevatorEntity> elevators,
    String? selectedCity,
  ) {
    if (selectedCity == null || selectedCity.isEmpty) {
      return ElevatorDisplaySorter.sort(elevators);
    }

    final city = selectedCity.trim().toLowerCase();
    return ElevatorDisplaySorter.sort(
      elevators.where((elevator) {
        final elevatorCity = elevator.normalizedCity?.toLowerCase() ?? '';
        return elevatorCity == city;
      }),
    );
  }

  ServiceRequestState copyWith({
    List<ElevatorEntity>? elevators,
    List<ElevatorEntity>? filteredElevators,
    String? selectedCity,
    bool clearCity = false,
    ElevatorEntity? selectedElevator,
    bool clearSelectedElevator = false,
    String? selectedElevatorNumber,
    bool clearSelectedElevatorNumber = false,
    bool? isLoading,
    bool? hasLoadedOnce,
    bool? isSavingElevator,
    bool? isSubmittingRequest,
  }) {
    final resolvedElevators = elevators ?? this.elevators;
    final resolvedSelectedCity = clearCity
        ? null
        : (selectedCity ?? this.selectedCity);

    return ServiceRequestState(
      elevators: resolvedElevators,
      filteredElevators:
          filteredElevators ??
          buildFilteredElevators(resolvedElevators, resolvedSelectedCity),
      selectedCity: resolvedSelectedCity,
      selectedElevator: clearSelectedElevator
          ? null
          : (selectedElevator ?? this.selectedElevator),
      selectedElevatorNumber: clearSelectedElevatorNumber
          ? null
          : (selectedElevatorNumber ?? this.selectedElevatorNumber),
      isLoading: isLoading ?? this.isLoading,
      hasLoadedOnce: hasLoadedOnce ?? this.hasLoadedOnce,
      isSavingElevator: isSavingElevator ?? this.isSavingElevator,
      isSubmittingRequest: isSubmittingRequest ?? this.isSubmittingRequest,
    );
  }

  @override
  List<Object?> get props => [
    elevators,
    selectedCity,
    selectedElevator,
    selectedElevatorNumber,
    isLoading,
    hasLoadedOnce,
    isSavingElevator,
    isSubmittingRequest,
  ];
}

sealed class ServiceRequestEffect {
  const ServiceRequestEffect();
}

class ServiceRequestOperationFailed extends ServiceRequestEffect {
  final ServiceRequestOperation operation;
  final String message;

  const ServiceRequestOperationFailed({
    required this.operation,
    required this.message,
  });
}

class ElevatorSavedSuccessfully extends ServiceRequestEffect {
  final ServiceRequestOperation operation;

  const ElevatorSavedSuccessfully({required this.operation});
}

class ServiceRequestSubmittedSuccessfully extends ServiceRequestEffect {
  const ServiceRequestSubmittedSuccessfully();
}
