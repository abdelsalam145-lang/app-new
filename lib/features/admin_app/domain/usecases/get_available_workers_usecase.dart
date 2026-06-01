import 'package:asemaa_elkoon/features/admin_app/domain/entities/worker_summary_entity.dart';
import 'package:asemaa_elkoon/features/admin_app/domain/repositories/admin_order_repository.dart';

class GetAvailableWorkersUseCase {
  final AdminOrderRepository _repository;

  const GetAvailableWorkersUseCase(this._repository);

  Future<List<WorkerSummaryEntity>> call() => _repository.getAvailableWorkers();
}
