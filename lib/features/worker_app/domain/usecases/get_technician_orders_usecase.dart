import 'package:asemaa_elkoon/features/worker_app/domain/entities/technician_order_entity.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/repositories/technician_orders_repository.dart';

class GetTechnicianOrdersUseCase {
  final TechnicianOrdersRepository _repository;

  GetTechnicianOrdersUseCase(this._repository);

  Future<List<TechnicianOrderEntity>> call() => _repository.getOrders();
}
