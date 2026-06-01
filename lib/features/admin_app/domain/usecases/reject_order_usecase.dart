import 'package:asemaa_elkoon/features/admin_app/domain/repositories/admin_order_repository.dart';

class RejectOrderUseCase {
  final AdminOrderRepository _repository;

  const RejectOrderUseCase(this._repository);

  Future<void> call(int orderId) => _repository.rejectOrder(orderId);
}
