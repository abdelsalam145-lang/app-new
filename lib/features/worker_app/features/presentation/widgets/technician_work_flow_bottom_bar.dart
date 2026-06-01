import 'package:asemaa_elkoon/features/worker_app/features/presentation/cubit/technician_work_flow_state.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/cubit/technician_work_form_state.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/widgets/technician_submit_bar.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';

class TechnicianWorkFlowBottomBar extends StatelessWidget {
  final TechnicianWorkFlowState flowState;
  final TechnicianWorkFormState? activeFormState;
  final VoidCallback onPrimaryAction;

  const TechnicianWorkFlowBottomBar({
    super.key,
    required this.flowState,
    required this.activeFormState,
    required this.onPrimaryAction,
  });

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final label = _resolveLabel(loc);
    if (label == null) return const SizedBox.shrink();

    return TechnicianSubmitBar(
      label: label,
      onSubmit: onPrimaryAction,
      enableLoading: _shouldEnableLoading(),
    );
  }

  String? _resolveLabel(AppLocalizations loc) {
    if (flowState.isOnDetailsStep) {
      if (flowState.maxReachedStep <= flowState.currentStep) return null;
      return loc.next;
    }

    if (activeFormState == null) return null;

    if (flowState.isOnStartWorkStep) {
      if (flowState.maxReachedStep >= TechnicianWorkFlowStep.endWork.index) {
        return loc.next;
      }
      return loc.technician_start_work_btn;
    }

    if (flowState.isOnEndWorkStep) {
      return loc.technician_end_work_btn;
    }

    return null;
  }

  bool _shouldEnableLoading() {
    if (flowState.isOnStartWorkStep &&
        flowState.maxReachedStep >= TechnicianWorkFlowStep.endWork.index) {
      return false;
    }
    return activeFormState != null;
  }
}
