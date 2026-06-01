import 'package:asemaa_elkoon/features/admin_app/domain/entities/worker_summary_entity.dart';

sealed class AssignTechnicianState {}

class AssignTechnicianInitial extends AssignTechnicianState {}

class AssignTechnicianLoading extends AssignTechnicianState {}

class AssignTechnicianLoaded extends AssignTechnicianState {
  final List<WorkerSummaryEntity> workers;
  final int? busyWorkerId;
  final String? assignError;

  AssignTechnicianLoaded({
    required this.workers,
    this.busyWorkerId,
    this.assignError,
  });
}

class AssignTechnicianFetchError extends AssignTechnicianState {
  final String message;

  AssignTechnicianFetchError(this.message);
}

class AssignTechnicianDone extends AssignTechnicianState {}
