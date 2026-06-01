import 'package:asemaa_elkoon/features/order_details/domain/entities/order_details_entity.dart';
import 'package:asemaa_elkoon/features/order_details/domain/repositories/order_details_repository.dart';

class GetOrderDetailsUseCase {
  final OrderDetailsRepository _repository;

  GetOrderDetailsUseCase(this._repository);

  Future<OrderDetailsEntity> call(int orderId) {
    return _repository.getOrderDetails(orderId);
  }
}
