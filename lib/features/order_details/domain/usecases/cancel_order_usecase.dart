import 'package:asemaa_elkoon/features/order_details/domain/repositories/order_details_repository.dart';

class CancelOrderUseCase {
  final OrderDetailsRepository _repository;

  CancelOrderUseCase(this._repository);

  Future<void> call(int orderId, {String? reason}) {
    return _repository.cancelOrder(orderId, reason: reason);
  }
}
