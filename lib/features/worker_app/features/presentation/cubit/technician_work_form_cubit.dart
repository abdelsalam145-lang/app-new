import 'dart:async';

import 'package:asemaa_elkoon/features/worker_app/domain/entities/technician_work_form_draft.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/entities/technician_end_work_outcome.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/entities/technician_work_media.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/entities/update_technician_order_status_params.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/repositories/technician_work_form_draft_repository.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/cubit/technician_work_form_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TechnicianWorkFormCubit extends Cubit<TechnicianWorkFormState> {
  final TechnicianWorkFormDraftRepository _draftRepository;

  TechnicianWorkFormCubit.startWork({
    required int orderId,
    required TechnicianWorkFormDraftRepository draftRepository,
  }) : _draftRepository = draftRepository,
       super(TechnicianWorkFormState.startWork(orderId: orderId)) {
    unawaited(restoreDraft());
  }

  TechnicianWorkFormCubit.endWork({
    required int orderId,
    required TechnicianWorkFormDraftRepository draftRepository,
  }) : _draftRepository = draftRepository,
       super(TechnicianWorkFormState.endWork(orderId: orderId)) {
    unawaited(restoreDraft());
  }

  Future<void> restoreDraft() async {
    emit(state.copyWith(isRestoringDraft: true));
    final draft = await _draftRepository.getDraft(
      orderId: state.orderId,
      formType: state.formType,
    );
    if (isClosed) return;

    if (draft == null) {
      emit(state.copyWith(isRestoringDraft: false));
      return;
    }

    emit(
      state.copyWith(
        mediaFiles: List<TechnicianWorkMediaEntity>.unmodifiable(
          draft.mediaFiles,
        ),
        outcome: draft.outcome,
        report: draft.report,
        reason: draft.reason,
        spareParts: draft.spareParts,
        isRestoringDraft: false,
      ),
    );
  }

  Future<void> addMediaFiles(List<TechnicianWorkMediaSource> files) async {
    if (files.isEmpty) return;

    final updatedFiles = await _draftRepository.cacheMediaFiles(
      orderId: state.orderId,
      formType: state.formType,
      existingMedia: state.mediaFiles,
      sourceFiles: files,
    );
    if (isClosed) return;

    emit(state.copyWith(mediaFiles: updatedFiles));
    await _persistDraft();
  }

  Future<void> removeMediaFile(TechnicianWorkMediaEntity file) async {
    final updated = state.mediaFiles
        .where((item) => item.id != file.id)
        .toList(growable: false);
    emit(state.copyWith(mediaFiles: updated));
    await _draftRepository.deleteMediaFile(file);
    await _persistDraft();
  }

  void setReport(String value) {
    if (state.report == value) return;
    emit(state.copyWith(report: value));
    unawaited(_persistDraft());
  }

  void setReason(String value) {
    if (state.reason == value) return;
    emit(state.copyWith(reason: value));
    unawaited(_persistDraft());
  }

  void setSpareParts(String value) {
    if (state.spareParts == value) return;
    emit(state.copyWith(spareParts: value));
    unawaited(_persistDraft());
  }

  void setEndWorkOutcome(TechnicianEndWorkOutcome outcome) {
    if (state.outcome == outcome) return;
    emit(
      state.copyWith(
        outcome: outcome,
        report: outcome == TechnicianEndWorkOutcome.complete
            ? state.report
            : '',
        reason: outcome == TechnicianEndWorkOutcome.notComplete
            ? state.reason
            : '',
        spareParts: outcome == TechnicianEndWorkOutcome.needSpareParts
            ? state.spareParts
            : '',
      ),
    );
    unawaited(_persistDraft());
  }

  TechnicianWorkFormValidationError? validateForCurrentStep() {
    if (state.currentStep == 0 && state.mediaFiles.isEmpty) {
      return TechnicianWorkFormValidationError.mediaRequired;
    }
    return null;
  }

  TechnicianWorkFormValidationError? validateForSubmission() {
    if (state.mediaFiles.isEmpty) {
      return TechnicianWorkFormValidationError.mediaRequired;
    }

    if (state.isEndWork) {
      if (state.outcome == null) {
        return TechnicianWorkFormValidationError.outcomeRequired;
      }
      if (state.requiresReport && state.normalizedReport.isEmpty) {
        return TechnicianWorkFormValidationError.reportRequired;
      }
      if (state.requiresReason && state.normalizedReason.isEmpty) {
        return TechnicianWorkFormValidationError.reasonRequired;
      }
      if (state.requiresSpareParts && state.normalizedSpareParts.isEmpty) {
        return TechnicianWorkFormValidationError.sparePartsRequired;
      }
    }

    return null;
  }

  UpdateTechnicianOrderStatusParams buildSubmissionParams() {
    if (state.isStartWork) {
      return UpdateTechnicianOrderStatusParams(
        orderId: state.orderId,
        status: state.submissionStatus,
        imagesBefore: state.mediaFiles,
      );
    }

    if (state.requiresReason && state.normalizedReason.isEmpty) {
      throw ArgumentError(
        'reason is required when submitting an incomplete end-work form.',
      );
    }
    if (state.requiresSpareParts && state.normalizedSpareParts.isEmpty) {
      throw ArgumentError(
        'spareParts is required when submitting a need-spare-parts end-work form.',
      );
    }

    return UpdateTechnicianOrderStatusParams(
      orderId: state.orderId,
      status: state.submissionStatus,
      imagesAfter: state.mediaFiles,
      report: state.normalizedReport.isEmpty ? null : state.normalizedReport,
      reason: state.normalizedReason.isEmpty ? null : state.normalizedReason,
      spareParts: state.normalizedSpareParts.isEmpty
          ? null
          : state.normalizedSpareParts,
    );
  }

  Future<void> clearDraft() {
    return _draftRepository.clearDraft(
      orderId: state.orderId,
      formType: state.formType,
    );
  }

  Future<void> _persistDraft() {
    return _draftRepository.saveDraft(
      TechnicianWorkFormDraft(
        orderId: state.orderId,
        formType: state.formType,
        mediaFiles: state.mediaFiles,
        outcome: state.outcome,
        report: state.report,
        reason: state.reason,
        spareParts: state.spareParts,
        updatedAt: DateTime.now(),
      ),
    );
  }
}

class TechnicianStartWorkFormCubit extends TechnicianWorkFormCubit {
  TechnicianStartWorkFormCubit({
    required super.orderId,
    required super.draftRepository,
  }) : super.startWork();
}

class TechnicianEndWorkFormCubit extends TechnicianWorkFormCubit {
  TechnicianEndWorkFormCubit({
    required super.orderId,
    required super.draftRepository,
  }) : super.endWork();
}
