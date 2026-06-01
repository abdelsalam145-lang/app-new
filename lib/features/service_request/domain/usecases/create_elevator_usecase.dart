import 'package:asemaa_elkoon/features/service_request/domain/entities/create_elevator_params.dart';
import 'package:asemaa_elkoon/features/service_request/domain/entities/elevator_entity.dart';
import 'package:asemaa_elkoon/features/service_request/domain/repositories/service_request_repository.dart';

class CreateElevatorUseCase {
  final ServiceRequestRepository _repository;

  CreateElevatorUseCase(this._repository);

  Future<ElevatorEntity> call(CreateElevatorParams params) =>
      _repository.createElevator(params);
}
