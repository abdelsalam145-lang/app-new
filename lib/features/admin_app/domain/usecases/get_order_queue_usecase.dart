import 'package:asemaa_elkoon/features/admin_app/domain/entities/admin_order_entity.dart';
import 'package:asemaa_elkoon/features/admin_app/domain/repositories/admin_order_repository.dart';

class GetOrderQueueUseCase {
  final AdminOrderRepository _repository;

  const GetOrderQueueUseCase(this._repository);

  Future<List<AdminOrderEntity>> call() => _repository.getOrderQueue();
}
