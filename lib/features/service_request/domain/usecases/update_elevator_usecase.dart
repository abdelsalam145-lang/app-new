import 'package:asemaa_elkoon/features/service_request/domain/entities/create_elevator_params.dart';
import 'package:asemaa_elkoon/features/service_request/domain/entities/elevator_entity.dart';
import 'package:asemaa_elkoon/features/service_request/domain/repositories/service_request_repository.dart';

class UpdateElevatorUseCase {
  final ServiceRequestRepository _repository;

  UpdateElevatorUseCase(this._repository);

  Future<ElevatorEntity> call(int id, CreateElevatorParams params) =>
      _repository.updateElevator(id, params);
}
