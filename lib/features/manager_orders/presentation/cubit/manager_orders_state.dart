import 'package:asemaa_elkoon/features/manager_orders/domain/entities/manager_order_entity.dart';
import 'package:equatable/equatable.dart';

sealed class ManagerOrdersState extends Equatable {
  const ManagerOrdersState();

  @override
  List<Object?> get props => [];
}

class ManagerOrdersLoading extends ManagerOrdersState {
  const ManagerOrdersLoading();
}

class ManagerOrdersLoaded extends ManagerOrdersState {
  final List<ManagerOrderEntity> orders;

  const ManagerOrdersLoaded(this.orders);

  @override
  List<Object?> get props => [orders];
}

class ManagerOrdersError extends ManagerOrdersState {
  final String message;

  const ManagerOrdersError(this.message);

  @override
  List<Object?> get props => [message];
}
