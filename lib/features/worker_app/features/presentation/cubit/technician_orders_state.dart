import 'package:asemaa_elkoon/features/worker_app/domain/entities/technician_order_entity.dart';
import 'package:equatable/equatable.dart';

sealed class TechnicianOrdersState extends Equatable {
  const TechnicianOrdersState();

  @override
  List<Object?> get props => [];
}

class TechnicianOrdersLoading extends TechnicianOrdersState {
  const TechnicianOrdersLoading();
}

class TechnicianOrdersLoaded extends TechnicianOrdersState {
  final List<TechnicianOrderEntity> orders;

  const TechnicianOrdersLoaded(this.orders);

  @override
  List<Object?> get props => [orders];
}

class TechnicianOrdersError extends TechnicianOrdersState {
  final String message;

  const TechnicianOrdersError(this.message);

  @override
  List<Object?> get props => [message];
}
