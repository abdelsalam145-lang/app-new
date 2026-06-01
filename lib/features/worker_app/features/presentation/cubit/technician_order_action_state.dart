import 'package:asemaa_elkoon/features/worker_app/domain/entities/technician_order_status.dart';
import 'package:equatable/equatable.dart';

sealed class TechnicianOrderActionState extends Equatable {
  const TechnicianOrderActionState();

  bool get isSubmitting => false;
  String? get failureMessage => null;
  TechnicianOrderStatus? get successStatus => null;

  @override
  List<Object?> get props => [];
}

class TechnicianOrderActionIdle extends TechnicianOrderActionState {
  const TechnicianOrderActionIdle();
}

class TechnicianOrderActionSubmitting extends TechnicianOrderActionState {
  const TechnicianOrderActionSubmitting();

  @override
  bool get isSubmitting => true;
}

class TechnicianOrderActionSuccess extends TechnicianOrderActionState {
  final TechnicianOrderStatus status;

  const TechnicianOrderActionSuccess(this.status);

  @override
  TechnicianOrderStatus get successStatus => status;

  @override
  List<Object?> get props => [status];
}

class TechnicianOrderActionFailure extends TechnicianOrderActionState {
  final String message;

  const TechnicianOrderActionFailure(this.message);

  @override
  String get failureMessage => message;

  @override
  List<Object?> get props => [message];
}
