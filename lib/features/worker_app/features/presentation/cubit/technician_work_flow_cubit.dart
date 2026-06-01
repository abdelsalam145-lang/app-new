import 'dart:async';

import 'package:asemaa_elkoon/features/order_details/domain/entities/order_details_entity.dart';
import 'package:asemaa_elkoon/features/worker_app/data/datasources/technician_work_form_step_local_data_source.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/entities/technician_work_form_type.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/cubit/technician_work_flow_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TechnicianWorkFlowCubit extends Cubit<TechnicianWorkFlowState> {
  final TechnicianWorkFormStepLocalDataSource _stepLocalDataSource;

  TechnicianWorkFlowCubit({
    required int orderId,
    required TechnicianWorkFormStepLocalDataSource stepLocalDataSource,
  }) : _stepLocalDataSource = stepLocalDataSource,
       super(
         TechnicianWorkFlowState(
           orderId: orderId,
           currentStep: _restoreCachedStep(stepLocalDataSource, orderId),
           maxReachedStep: _restoreCachedStep(stepLocalDataSource, orderId),
         ),
       );

  static int _restoreCachedStep(
    TechnicianWorkFormStepLocalDataSource ds,
    int orderId,
  ) {
    final cached = ds.getStep(
      orderId: orderId,
      formType: TechnicianWorkFormType.workflow,
    );
    if (cached == null) return TechnicianWorkFlowState.firstStepIndex;
    return _clamp(cached);
  }

  void applyOrderStatus(OrderDetailsStatus status) {
    if (status == state.orderStatus) return;

    final inferredMax = _maxReachableForStatus(status);
    final newMax = inferredMax > state.maxReachedStep
        ? inferredMax
        : state.maxReachedStep;

    final hasCachedStep =
        _stepLocalDataSource.getStep(
          orderId: state.orderId,
          formType: TechnicianWorkFormType.workflow,
        ) !=
        null;

    var nextCurrent = state.currentStep;
    // If the technician has never visited the flow yet and the order is
    // already past the Start Work stage, jump straight to End Work.
    if (!hasCachedStep && status == OrderDetailsStatus.inProgress) {
      nextCurrent = TechnicianWorkFlowStep.endWork.index;
    }

    final stepChanged = nextCurrent != state.currentStep;

    emit(
      state.copyWith(
        currentStep: nextCurrent,
        maxReachedStep: newMax,
        orderStatus: status,
      ),
    );

    if (stepChanged) unawaited(_persistStep(nextCurrent));
  }

  void nextStep() => goToStep(state.currentStep + 1);

  void previousStep() => goToStep(state.currentStep - 1);

  void goToStep(int step) {
    final clamped = _clamp(step);
    if (clamped > state.maxReachedStep) return;
    if (clamped == state.currentStep) return;
    emit(state.copyWith(currentStep: clamped));
    unawaited(_persistStep(clamped));
  }

  Future<void> advanceToEndWork() async {
    final endIndex = TechnicianWorkFlowStep.endWork.index;
    if (state.currentStep == endIndex && state.maxReachedStep >= endIndex) {
      return;
    }
    emit(
      state.copyWith(
        currentStep: endIndex,
        maxReachedStep: endIndex > state.maxReachedStep
            ? endIndex
            : state.maxReachedStep,
      ),
    );
    await _persistStep(endIndex);
  }

  Future<void> clearCachedStep() {
    return _stepLocalDataSource.clearStep(
      orderId: state.orderId,
      formType: TechnicianWorkFormType.workflow,
    );
  }

  Future<void> _persistStep(int step) {
    return _stepLocalDataSource.saveStep(
      orderId: state.orderId,
      formType: TechnicianWorkFormType.workflow,
      stepIndex: step,
    );
  }

  static int _clamp(int step) {
    if (step < TechnicianWorkFlowState.firstStepIndex) {
      return TechnicianWorkFlowState.firstStepIndex;
    }
    if (step > TechnicianWorkFlowState.lastStepIndex) {
      return TechnicianWorkFlowState.lastStepIndex;
    }
    return step;
  }

  static int _maxReachableForStatus(OrderDetailsStatus status) {
    switch (status) {
      case OrderDetailsStatus.arrived:
        return TechnicianWorkFlowStep.startWork.index;
      case OrderDetailsStatus.inProgress:
      case OrderDetailsStatus.complete:
      case OrderDetailsStatus.notComplete:
      case OrderDetailsStatus.needSpareParts:
        return TechnicianWorkFlowStep.endWork.index;
      case OrderDetailsStatus.pending:
      case OrderDetailsStatus.assigned:
      case OrderDetailsStatus.accepted:
      case OrderDetailsStatus.rejected:
      case OrderDetailsStatus.cancelled:
      case OrderDetailsStatus.unknown:
        return TechnicianWorkFlowStep.details.index;
    }
  }
}
