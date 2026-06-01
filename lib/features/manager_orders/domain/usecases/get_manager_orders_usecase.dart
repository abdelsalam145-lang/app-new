import 'package:asemaa_elkoon/features/manager_orders/domain/entities/manager_order_entity.dart';
import 'package:asemaa_elkoon/features/manager_orders/domain/repositories/manager_orders_repository.dart';

class GetManagerOrdersUseCase {
  final ManagerOrdersRepository _repository;

  GetManagerOrdersUseCase(this._repository);

  Future<List<ManagerOrderEntity>> call() => _repository.getOrders();
}
