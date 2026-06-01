import 'package:asemaa_elkoon/features/service_request/domain/repositories/service_request_repository.dart';
import 'package:asemaa_elkoon/features/service_request/domain/entities/service_request_params.dart';

class SubmitServiceRequestUseCase {
  final ServiceRequestRepository _repository;

  SubmitServiceRequestUseCase(this._repository);

  Future<void> call(ServiceRequestParams params) =>
      _repository.submitRequest(params);
}
