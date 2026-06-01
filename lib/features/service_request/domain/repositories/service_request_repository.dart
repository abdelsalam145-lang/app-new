import 'package:asemaa_elkoon/features/service_request/domain/entities/create_elevator_params.dart';
import 'package:asemaa_elkoon/features/service_request/domain/entities/elevator_entity.dart';
import 'package:asemaa_elkoon/features/service_request/domain/entities/service_request_params.dart';

abstract class ServiceRequestRepository {
  Future<List<ElevatorEntity>> getUserElevators();
  Future<ElevatorEntity> createElevator(CreateElevatorParams params);
  Future<ElevatorEntity> updateElevator(int id, CreateElevatorParams params);
  Future<void> submitRequest(ServiceRequestParams params);
}
