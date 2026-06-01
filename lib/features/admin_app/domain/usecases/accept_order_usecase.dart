import 'package:asemaa_elkoon/features/admin_app/domain/repositories/admin_order_repository.dart';

class AcceptOrderUseCase {
  final AdminOrderRepository _repository;

  const AcceptOrderUseCase(this._repository);

  Future<void> call(int orderId) => _repository.acceptOrder(orderId);
}
