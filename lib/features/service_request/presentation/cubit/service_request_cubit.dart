import 'dart:async';

import 'package:asemaa_elkoon/core/error/app_error_messages.dart';
import 'package:asemaa_elkoon/core/error/app_exception.dart';
import 'package:asemaa_elkoon/core/helper/map_coordinate_utils.dart';
import 'package:asemaa_elkoon/features/service_request/domain/entities/create_elevator_params.dart';
import 'package:asemaa_elkoon/features/service_request/domain/entities/elevator_entity.dart';
import 'package:asemaa_elkoon/features/service_request/domain/entities/service_request_params.dart';
import 'package:asemaa_elkoon/features/service_request/domain/usecases/create_elevator_usecase.dart';
import 'package:asemaa_elkoon/features/service_request/domain/usecases/get_user_elevators_usecase.dart';
import 'package:asemaa_elkoon/features/service_request/domain/usecases/submit_service_request_usecase.dart';
import 'package:asemaa_elkoon/features/service_request/domain/usecases/update_elevator_usecase.dart';
import 'package:asemaa_elkoon/features/service_request/presentation/cubit/service_request_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ServiceRequestCubit extends Cubit<ServiceRequestState> {
  final GetUserElevatorsUseCase _getUserElevators;
  final CreateElevatorUseCase _createElevator;
  final UpdateElevatorUseCase _updateElevator;
  final SubmitServiceRequestUseCase _submitRequest;

  ServiceRequestCubit({
    required GetUserElevatorsUseCase getUserElevators,
    required CreateElevatorUseCase createElevator,
    required UpdateElevatorUseCase updateElevator,
    required SubmitServiceRequestUseCase submitRequest,
  }) : _getUserElevators = getUserElevators,
       _createElevator = createElevator,
       _updateElevator = updateElevator,
       _submitRequest = submitRequest,
       super(const ServiceRequestState.initial());

  final StreamController<ServiceRequestEffect> _effectsController =
      StreamController<ServiceRequestEffect>.broadcast();

  Stream<ServiceRequestEffect> get effects => _effectsController.stream;

  void _safeEmit(ServiceRequestState s) {
    if (!isClosed) emit(s);
  }

  void _emitEffect(ServiceRequestEffect effect) {
    if (!_effectsController.isClosed) _effectsController.add(effect);
  }

  String _safeMessage(AppException e) => e.message.isNotEmpty
      ? e.message
      : AppErrorMessages.resolve(AppErrorMessageKey.generic);

  ElevatorEntity? _selectedElevatorFromList(
    List<ElevatorEntity> elevators, {
    int? preferredId,
    int? fallbackId,
  }) {
    final id = preferredId ?? fallbackId;
    if (id == null) return null;

    for (final elevator in elevators) {
      if (elevator.id == id) {
        return _mergeElevators(state.selectedElevator, elevator);
      }
    }
    return null;
  }

  ElevatorEntity _mergeElevators(
    ElevatorEntity? primary,
    ElevatorEntity secondary,
  ) {
    final base = primary;
    if (base == null) return secondary;

    String? pickText(String? first, String? second) {
      final primaryText = first?.trim() ?? '';
      if (primaryText.isNotEmpty) return primaryText;
      final secondaryText = second?.trim() ?? '';
      return secondaryText.isEmpty ? null : secondaryText;
    }

    final numbers = base.sanitizedElevatorNumbers.isNotEmpty
        ? base.sanitizedElevatorNumbers
        : secondary.sanitizedElevatorNumbers;

    final baseHasCoordinates = MapCoordinateUtils.hasUsableCoordinates(
      base.lat,
      base.lng,
    );
    final resolvedLat = baseHasCoordinates ? base.lat : secondary.lat;
    final resolvedLng = baseHasCoordinates ? base.lng : secondary.lng;

    return secondary.copyWith(
      id: base.id ?? secondary.id,
      elevatorNumbers: numbers,
      elevatorname: pickText(base.elevatorname, secondary.elevatorname),
      district: pickText(base.district, secondary.district),
      elevatorType: pickText(base.elevatorType, secondary.elevatorType),
      address: pickText(base.address, secondary.address) ?? '',
      lat: resolvedLat,
      lng: resolvedLng,
      officialNumber: pickText(base.officialNumber, secondary.officialNumber),
      officialName: pickText(base.officialName, secondary.officialName),
      city: pickText(base.city, secondary.city),
      isSubscribed: base.isSubscribed || secondary.isSubscribed,
      isActive: base.isActive || secondary.isActive,
      hasActiveElevator: base.hasActiveElevator || secondary.hasActiveElevator,
      paymentPlan: pickText(base.paymentPlan, secondary.paymentPlan),
      startDate: base.startDate ?? secondary.startDate,
      endDate: base.endDate ?? secondary.endDate,
      maintenanceDate: base.maintenanceDate ?? secondary.maintenanceDate,
    );
  }

  List<ElevatorEntity> _upsertElevator(
    List<ElevatorEntity> elevators,
    ElevatorEntity elevator,
  ) {
    final items = List<ElevatorEntity>.from(elevators);
    final index = items.indexWhere((item) => item.id == elevator.id);
    if (index == -1) {
      items.insert(0, elevator);
      return List<ElevatorEntity>.unmodifiable(items);
    }

    items[index] = _mergeElevators(elevator, items[index]);
    return List<ElevatorEntity>.unmodifiable(items);
  }

  Future<void> _reloadElevators({
    String? selectedCity,
    int? preferredSelectedElevatorId,
    bool clearSelectedElevator = false,
  }) async {
    final elevators = await _getUserElevators();
    final selectedElevator = clearSelectedElevator
        ? null
        : _selectedElevatorFromList(
            elevators,
            preferredId: preferredSelectedElevatorId,
            fallbackId: state.selectedElevator?.id,
          );

    // Dynamic extraction helper to keep the selected number updated or default it safely
    final activeNumbers =
        selectedElevator?.sanitizedElevatorNumbers ?? const [];

    final updatedNumber =
        (state.selectedElevatorNumber != null &&
            activeNumbers.contains(state.selectedElevatorNumber))
        ? state.selectedElevatorNumber
        : activeNumbers.firstOrNull;

    _safeEmit(
      state.copyWith(
        elevators: selectedElevator == null
            ? elevators
            : _upsertElevator(elevators, selectedElevator),
        selectedCity: selectedCity ?? state.selectedCity,
        selectedElevator: selectedElevator,
        selectedElevatorNumber: updatedNumber,
        clearSelectedElevator: clearSelectedElevator,
        clearSelectedElevatorNumber: updatedNumber == null,
        isLoading: false,
        hasLoadedOnce: true,
        isSavingElevator: false,
        isSubmittingRequest: false,
      ),
    );
  }

  Future<void> loadElevators({String? initialCity}) async {
    _safeEmit(
      state.copyWith(
        isLoading: true,
        selectedCity: initialCity ?? state.selectedCity,
      ),
    );
    try {
      await _reloadElevators(selectedCity: initialCity ?? state.selectedCity);
    } on AppException catch (e) {
      _safeEmit(state.copyWith(isLoading: false, hasLoadedOnce: true));
      _emitEffect(
        ServiceRequestOperationFailed(
          operation: ServiceRequestOperation.loadElevators,
          message: _safeMessage(e),
        ),
      );
    } catch (_) {
      _safeEmit(state.copyWith(isLoading: false, hasLoadedOnce: true));
      _emitEffect(
        ServiceRequestOperationFailed(
          operation: ServiceRequestOperation.loadElevators,
          message: AppErrorMessages.resolve(AppErrorMessageKey.elevatorsLoad),
        ),
      );
    }
  }

  void filterByCity(String city) {
    _safeEmit(state.copyWith(selectedCity: city, clearSelectedElevator: true));
  }

  void selectElevator(ElevatorEntity elevator) {
    final firstNumber = elevator.primaryElevatorNumber;
    _safeEmit(
      state.copyWith(
        selectedElevator: elevator,
        selectedElevatorNumber: firstNumber,
        clearSelectedElevatorNumber: firstNumber == null,
      ),
    );
  }

  void selectElevatorNumber(String number) {
    _safeEmit(state.copyWith(selectedElevatorNumber: number));
  }

  Future<void> addNewElevator(CreateElevatorParams params) async {
    if (state.isSavingElevator) return;
    _safeEmit(state.copyWith(isSavingElevator: true));
    try {
      final elevator = await _createElevator(params);

      final firstNumber = elevator.primaryElevatorNumber;

      _safeEmit(
        state.copyWith(
          elevators: _upsertElevator(state.elevators, elevator),
          selectedCity: params.city,
          selectedElevator: elevator,
          selectedElevatorNumber: firstNumber,
          clearSelectedElevatorNumber: firstNumber == null,
          isSavingElevator: false,
          hasLoadedOnce: true,
        ),
      );
      _emitEffect(
        const ElevatorSavedSuccessfully(
          operation: ServiceRequestOperation.createElevator,
        ),
      );
      // The create endpoint does not reliably return is_active; reload to get
      // the correct server-side status so the Inactive badge is not shown.
      await _reloadElevators(
        selectedCity: params.city,
        preferredSelectedElevatorId: elevator.id,
      );
    } on AppException catch (e) {
      _safeEmit(state.copyWith(isSavingElevator: false));
      _emitEffect(
        ServiceRequestOperationFailed(
          operation: ServiceRequestOperation.createElevator,
          message: _safeMessage(e),
        ),
      );
    } catch (_) {
      _safeEmit(state.copyWith(isSavingElevator: false));
      _emitEffect(
        ServiceRequestOperationFailed(
          operation: ServiceRequestOperation.createElevator,
          message: AppErrorMessages.resolve(AppErrorMessageKey.elevatorCreate),
        ),
      );
    }
  }

  Future<void> updateElevator(int id, CreateElevatorParams params) async {
    if (state.isSavingElevator) return;
    _safeEmit(state.copyWith(isSavingElevator: true));
    try {
      final elevator = await _updateElevator(id, params);

      final firstNumber = elevator.primaryElevatorNumber;

      _safeEmit(
        state.copyWith(
          elevators: _upsertElevator(state.elevators, elevator),
          selectedCity: params.city,
          selectedElevator: elevator,
          selectedElevatorNumber: firstNumber,
          clearSelectedElevatorNumber: firstNumber == null,
          isSavingElevator: false,
          hasLoadedOnce: true,
        ),
      );
      _emitEffect(
        const ElevatorSavedSuccessfully(
          operation: ServiceRequestOperation.updateElevator,
        ),
      );
    } on AppException catch (e) {
      _safeEmit(state.copyWith(isSavingElevator: false));
      _emitEffect(
        ServiceRequestOperationFailed(
          operation: ServiceRequestOperation.updateElevator,
          message: _safeMessage(e),
        ),
      );
    } catch (_) {
      _safeEmit(state.copyWith(isSavingElevator: false));
      _emitEffect(
        ServiceRequestOperationFailed(
          operation: ServiceRequestOperation.updateElevator,
          message: AppErrorMessages.resolve(AppErrorMessageKey.elevatorUpdate),
        ),
      );
    }
  }

  Future<void> submitRequest(ServiceRequestParams params) async {
    if (state.isSubmittingRequest) return;
    _safeEmit(state.copyWith(isSubmittingRequest: true));
    try {
      await _submitRequest(params);
      _safeEmit(state.copyWith(isSubmittingRequest: false));
      _emitEffect(const ServiceRequestSubmittedSuccessfully());
    } on AppException catch (e) {
      _safeEmit(state.copyWith(isSubmittingRequest: false));
      _emitEffect(
        ServiceRequestOperationFailed(
          operation: ServiceRequestOperation.submitRequest,
          message: _safeMessage(e),
        ),
      );
    } catch (_) {
      _safeEmit(state.copyWith(isSubmittingRequest: false));
      _emitEffect(
        ServiceRequestOperationFailed(
          operation: ServiceRequestOperation.submitRequest,
          message: AppErrorMessages.resolve(
            AppErrorMessageKey.serviceRequestSubmit,
          ),
        ),
      );
    }
  }

  @override
  Future<void> close() async {
    await _effectsController.close();
    return super.close();
  }
}
