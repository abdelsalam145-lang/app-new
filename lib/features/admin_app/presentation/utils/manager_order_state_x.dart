import 'package:asemaa_elkoon/features/admin_app/domain/entities/admin_order_entity.dart';
import 'package:asemaa_elkoon/features/admin_app/presentation/cubit/admin_order_state.dart';

extension ManagerOrderStateX on AdminOrderState {
  List<AdminOrderEntity> get visibleOrders => switch (this) {
    AdminOrderLoaded(:final orders) => orders,
    AdminOrderAssigning(:final orders) => orders,
    AdminOrderAccepting(:final orders) => orders,
    AdminOrderRejecting(:final orders) => orders,
    _ => const <AdminOrderEntity>[],
  };

  String? get displayErrorMessage => switch (this) {
    AdminOrderError(:final message) => message,
    _ => null,
  };

  bool get isLoading => this is AdminOrderLoading;

  bool isAcceptingOrder(int orderId) => switch (this) {
    AdminOrderAccepting(:final acceptingOrderId) => acceptingOrderId == orderId,
    _ => false,
  };

  bool isRejectingOrder(int orderId) => switch (this) {
    AdminOrderRejecting(:final rejectingOrderId) => rejectingOrderId == orderId,
    _ => false,
  };
}
