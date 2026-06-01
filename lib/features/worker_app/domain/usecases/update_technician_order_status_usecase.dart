import 'package:asemaa_elkoon/features/worker_app/domain/entities/update_technician_order_status_params.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/repositories/technician_order_status_repository.dart';

class UpdateTechnicianOrderStatusUseCase {
  final TechnicianOrderStatusRepository _repository;

  const UpdateTechnicianOrderStatusUseCase(this._repository);

  Future<void> call(UpdateTechnicianOrderStatusParams params) =>
      _repository.updateStatus(params);
}
