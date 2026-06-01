import 'package:asemaa_elkoon/features/admin_app/domain/entities/admin_order_entity.dart';
import 'package:equatable/equatable.dart';

abstract class AdminOrderState extends Equatable {
  const AdminOrderState();

  @override
  List<Object?> get props => [];
}

class AdminOrderInitial extends AdminOrderState {
  const AdminOrderInitial();
}

class AdminOrderLoading extends AdminOrderState {
  const AdminOrderLoading();
}

class AdminOrderLoaded extends AdminOrderState {
  final List<AdminOrderEntity> orders;

  const AdminOrderLoaded(this.orders);

  @override
  List<Object?> get props => [orders];
}

class AdminOrderAssigning extends AdminOrderState {
  final List<AdminOrderEntity> orders;
  final int assigningOrderId;

  const AdminOrderAssigning({
    required this.orders,
    required this.assigningOrderId,
  });

  @override
  List<Object?> get props => [orders, assigningOrderId];
}

class AdminOrderAccepting extends AdminOrderState {
  final List<AdminOrderEntity> orders;
  final int acceptingOrderId;

  const AdminOrderAccepting({
    required this.orders,
    required this.acceptingOrderId,
  });

  @override
  List<Object?> get props => [orders, acceptingOrderId];
}

class AdminOrderRejecting extends AdminOrderState {
  final List<AdminOrderEntity> orders;
  final int rejectingOrderId;

  const AdminOrderRejecting({
    required this.orders,
    required this.rejectingOrderId,
  });

  @override
  List<Object?> get props => [orders, rejectingOrderId];
}

class AdminOrderError extends AdminOrderState {
  final String message;

  const AdminOrderError(this.message);

  @override
  List<Object?> get props => [message];
}
