import 'package:asemaa_elkoon/features/worker_app/domain/entities/technician_media_pick_source.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/cubit/technician_work_flow_state.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/cubit/technician_work_form_cubit.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/cubit/technician_work_form_state.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/controllers/technician_media_picker_controller.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/widgets/end_work_form_content.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/widgets/start_work_form_content.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/widgets/technician_order_details_step_view.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/widgets/technician_work_form_scroll.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TechnicianWorkFlowStepContent extends StatelessWidget {
  final TechnicianWorkFlowState flowState;
  final TechnicianWorkFormState? activeFormState;
  final bool isSubmitting;

  const TechnicianWorkFlowStepContent({
    super.key,
    required this.flowState,
    required this.activeFormState,
    required this.isSubmitting,
  });

  @override
  Widget build(BuildContext context) {
    if (flowState.isOnDetailsStep) {
      return const TechnicianOrderDetailsStepView();
    }

    if (flowState.isOnStartWorkStep) {
      final formState = activeFormState;
      if (formState == null) return const SizedBox.shrink();

      final startFormCubit = context.read<TechnicianStartWorkFormCubit>();
      final mediaPickerController =
          context.read<TechnicianMediaPickerController>();
      final startWorkLocked =
          flowState.maxReachedStep >= TechnicianWorkFlowStep.endWork.index;

      return TechnicianWorkFormScroll(
        child: StartWorkFormContent(
          state: formState,
          onMediaPickRequested: (source) => _pickMediaForForm(
            controller: mediaPickerController,
            formCubit: startFormCubit,
            source: source,
          ),
          onMediaRemoved: startFormCubit.removeMediaFile,
          readOnly: startWorkLocked,
          isMediaSubmitting: isSubmitting,
        ),
      );
    }

    if (flowState.isOnEndWorkStep) {
      final formState = activeFormState;
      if (formState == null) return const SizedBox.shrink();

      final endFormCubit = context.read<TechnicianEndWorkFormCubit>();
      final mediaPickerController =
          context.read<TechnicianMediaPickerController>();
      return TechnicianWorkFormScroll(
        child: EndWorkFormContent(
          state: formState,
          onMediaPickRequested: (source) => _pickMediaForForm(
            controller: mediaPickerController,
            formCubit: endFormCubit,
            source: source,
          ),
          onMediaRemoved: endFormCubit.removeMediaFile,
          onOutcomeChanged: endFormCubit.setEndWorkOutcome,
          onReportChanged: endFormCubit.setReport,
          onReasonChanged: endFormCubit.setReason,
          onSparePartsChanged: endFormCubit.setSpareParts,
          isMediaSubmitting: isSubmitting,
        ),
      );
    }

    return const SizedBox.shrink();
  }

  Future<void> _pickMediaForForm({
    required TechnicianMediaPickerController controller,
    required TechnicianWorkFormCubit formCubit,
    required TechnicianMediaPickSource source,
  }) async {
    final files = await controller.pick(source);
    if (files.isEmpty) return;
    await formCubit.addMediaFiles(files);
  }
}
