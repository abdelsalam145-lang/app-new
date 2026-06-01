import 'package:asemaa_elkoon/core/error/app_error_messages.dart';
import 'package:asemaa_elkoon/core/error/app_exception.dart';
import 'package:asemaa_elkoon/features/service_request/data/datasources/service_request_remote_data_source.dart';
import 'package:asemaa_elkoon/features/service_request/domain/entities/create_elevator_params.dart';
import 'package:asemaa_elkoon/features/service_request/domain/entities/elevator_entity.dart';
import 'package:asemaa_elkoon/features/service_request/domain/entities/service_request_params.dart';
import 'package:asemaa_elkoon/features/service_request/domain/repositories/service_request_repository.dart';

class ServiceRequestRepositoryImpl implements ServiceRequestRepository {
  final ServiceRequestRemoteDataSource _remoteDataSource;

  ServiceRequestRepositoryImpl({
    required ServiceRequestRemoteDataSource remoteDataSource,
  }) : _remoteDataSource = remoteDataSource;

  @override
  Future<List<ElevatorEntity>> getUserElevators() async {
    try {
      return await _remoteDataSource.getUserElevators();
    } on AppException {
      rethrow;
    } catch (_) {
      throw AppException.localized(AppErrorMessageKey.elevatorsLoad);
    }
  }

  @override
  Future<ElevatorEntity> createElevator(CreateElevatorParams params) async {
    try {
      return await _remoteDataSource.createElevator(params);
    } on AppException {
      rethrow;
    } catch (_) {
      throw AppException.localized(AppErrorMessageKey.elevatorCreate);
    }
  }

  @override
  Future<ElevatorEntity> updateElevator(
    int id,
    CreateElevatorParams params,
  ) async {
    try {
      return await _remoteDataSource.updateElevator(id, params);
    } on AppException {
      rethrow;
    } catch (_) {
      throw AppException.localized(AppErrorMessageKey.elevatorUpdate);
    }
  }

  @override
  Future<void> submitRequest(ServiceRequestParams params) async {
    try {
      await _remoteDataSource.submitRequest(params);
    } on AppException {
      rethrow;
    } catch (_) {
      throw AppException.localized(AppErrorMessageKey.serviceRequestSubmit);
    }
  }
}
