import 'package:asemaa_elkoon/features/admin_app/domain/repositories/admin_order_repository.dart';

class AssignWorkerUseCase {
  final AdminOrderRepository _repository;

  const AssignWorkerUseCase(this._repository);

  Future<void> call(int orderId, int workerId) =>
      _repository.assignWorker(orderId, workerId);
}
