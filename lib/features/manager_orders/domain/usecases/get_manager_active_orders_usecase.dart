import 'package:asemaa_elkoon/features/manager_orders/domain/entities/manager_order_entity.dart';
import 'package:asemaa_elkoon/features/manager_orders/domain/repositories/manager_orders_repository.dart';

class GetManagerActiveOrdersUseCase {
  final ManagerOrdersRepository _repository;

  GetManagerActiveOrdersUseCase(this._repository);

  Future<List<ManagerOrderEntity>> call() => _repository.getActiveOrders();
}
