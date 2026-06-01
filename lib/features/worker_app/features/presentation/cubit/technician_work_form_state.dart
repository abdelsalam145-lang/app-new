import 'package:asemaa_elkoon/features/worker_app/domain/entities/technician_order_status.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/entities/technician_end_work_outcome.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/entities/technician_work_form_type.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/entities/technician_work_media.dart';
import 'package:equatable/equatable.dart';

enum TechnicianWorkFormValidationError {
  mediaRequired,
  outcomeRequired,
  reportRequired,
  reasonRequired,
  sparePartsRequired,
}

class TechnicianWorkFormState extends Equatable {
  final TechnicianWorkFormType formType;
  final int orderId;
  final int currentStep;
  final int lastStepIndex;
  final List<TechnicianWorkMediaEntity> mediaFiles;
  final String report;
  final String reason;
  final String spareParts;
  final TechnicianEndWorkOutcome? outcome;
  final bool isRestoringDraft;

  const TechnicianWorkFormState({
    required this.formType,
    required this.orderId,
    required this.currentStep,
    required this.lastStepIndex,
    this.mediaFiles = const [],
    this.report = '',
    this.reason = '',
    this.spareParts = '',
    this.outcome,
    this.isRestoringDraft = false,
  });

  factory TechnicianWorkFormState.startWork({
    required int orderId,
    int currentStep = 0,
  }) {
    return TechnicianWorkFormState(
      formType: TechnicianWorkFormType.startWork,
      orderId: orderId,
      currentStep: currentStep,
      lastStepIndex: 0,
    );
  }

  factory TechnicianWorkFormState.endWork({
    required int orderId,
    int currentStep = 0,
  }) {
    return TechnicianWorkFormState(
      formType: TechnicianWorkFormType.endWork,
      orderId: orderId,
      currentStep: currentStep,
      lastStepIndex: 0,
    );
  }

  bool get isStartWork => formType == TechnicianWorkFormType.startWork;
  bool get isEndWork => formType == TechnicianWorkFormType.endWork;
  bool get isLastStep => currentStep >= lastStepIndex;
  bool get canGoBackInForm => currentStep > 0;
  String get normalizedReport => report.trim();
  String get normalizedReason => reason.trim();
  String get normalizedSpareParts => spareParts.trim();

  TechnicianOrderStatus get submissionStatus {
    if (isStartWork) return TechnicianOrderStatus.inProgress;
    return outcome?.submissionStatus ?? TechnicianOrderStatus.notComplete;
  }

  bool get requiresReport => outcome == TechnicianEndWorkOutcome.complete;
  bool get requiresReason => outcome == TechnicianEndWorkOutcome.notComplete;
  bool get requiresSpareParts =>
      outcome == TechnicianEndWorkOutcome.needSpareParts;

  TechnicianWorkFormState copyWith({
    int? currentStep,
    List<TechnicianWorkMediaEntity>? mediaFiles,
    String? report,
    String? reason,
    String? spareParts,
    Object? outcome = _sentinel,
    bool? isRestoringDraft,
  }) {
    return TechnicianWorkFormState(
      formType: formType,
      orderId: orderId,
      currentStep: currentStep ?? this.currentStep,
      lastStepIndex: lastStepIndex,
      mediaFiles: mediaFiles ?? this.mediaFiles,
      report: report ?? this.report,
      reason: reason ?? this.reason,
      spareParts: spareParts ?? this.spareParts,
      outcome: identical(outcome, _sentinel)
          ? this.outcome
          : outcome as TechnicianEndWorkOutcome?,
      isRestoringDraft: isRestoringDraft ?? this.isRestoringDraft,
    );
  }

  @override
  List<Object?> get props => [
    formType,
    orderId,
    currentStep,
    lastStepIndex,
    mediaFiles,
    report,
    reason,
    spareParts,
    outcome,
    isRestoringDraft,
  ];
}

const _sentinel = Object();
