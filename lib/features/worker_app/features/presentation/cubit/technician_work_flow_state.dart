import 'package:asemaa_elkoon/features/order_details/domain/entities/order_details_entity.dart';
import 'package:equatable/equatable.dart';

enum TechnicianWorkFlowStep { details, startWork, endWork }

extension TechnicianWorkFlowStepX on TechnicianWorkFlowStep {
  int get index => TechnicianWorkFlowStep.values.indexOf(this);
}

class TechnicianWorkFlowState extends Equatable {
  static const int firstStepIndex = 0;
  static const int lastStepIndex = 2;

  final int orderId;
  final int currentStep;
  final int maxReachedStep;
  final OrderDetailsStatus orderStatus;

  const TechnicianWorkFlowState({
    required this.orderId,
    required this.currentStep,
    required this.maxReachedStep,
    this.orderStatus = OrderDetailsStatus.unknown,
  });

  bool get canGoBackInFlow => currentStep > firstStepIndex;

  bool get isOnDetailsStep =>
      currentStep == TechnicianWorkFlowStep.details.index;
  bool get isOnStartWorkStep =>
      currentStep == TechnicianWorkFlowStep.startWork.index;
  bool get isOnEndWorkStep =>
      currentStep == TechnicianWorkFlowStep.endWork.index;

  TechnicianWorkFlowStep get step => TechnicianWorkFlowStep.values[currentStep];

  TechnicianWorkFlowState copyWith({
    int? currentStep,
    int? maxReachedStep,
    OrderDetailsStatus? orderStatus,
  }) {
    return TechnicianWorkFlowState(
      orderId: orderId,
      currentStep: currentStep ?? this.currentStep,
      maxReachedStep: maxReachedStep ?? this.maxReachedStep,
      orderStatus: orderStatus ?? this.orderStatus,
    );
  }

  @override
  List<Object?> get props => [
    orderId,
    currentStep,
    maxReachedStep,
    orderStatus,
  ];
}
