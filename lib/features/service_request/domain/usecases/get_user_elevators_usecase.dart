import 'package:asemaa_elkoon/features/service_request/domain/entities/elevator_entity.dart';
import 'package:asemaa_elkoon/features/service_request/domain/repositories/service_request_repository.dart';

class GetUserElevatorsUseCase {
  final ServiceRequestRepository _repository;

  GetUserElevatorsUseCase(this._repository);

  Future<List<ElevatorEntity>> call() => _repository.getUserElevators();
}
