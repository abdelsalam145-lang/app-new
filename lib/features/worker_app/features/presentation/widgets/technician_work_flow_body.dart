import 'package:asemaa_elkoon/core/constants/custom_images.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/cubit/technician_work_flow_cubit.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/cubit/technician_work_flow_state.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/cubit/technician_work_form_state.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/widgets/technician_work_flow_step_content.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/widgets/technician_work_form_stepper.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TechnicianWorkFlowBody extends StatelessWidget {
  final TechnicianWorkFlowState flowState;
  final TechnicianWorkFormState? activeFormState;
  final bool isSubmitting;

  const TechnicianWorkFlowBody({
    super.key,
    required this.flowState,
    required this.activeFormState,
    required this.isSubmitting,
  });

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final steps = _buildSteps(loc);

    return ColoredBox(
      color: Colors.white,
      child: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(
                SizeConfig.w(20),
                SizeConfig.h(16),
                SizeConfig.w(20),
                SizeConfig.h(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  TechnicianWorkFormStepper(
                    steps: steps,
                    currentStep: flowState.currentStep,
                    maxReachedStep: flowState.maxReachedStep,
                    onStepTapped: (index) =>
                        context.read<TechnicianWorkFlowCubit>().goToStep(index),
                  ),
                ],
              ),
            ),
            Expanded(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 220),
                switchInCurve: Curves.easeOutCubic,
                switchOutCurve: Curves.easeInCubic,
                child: KeyedSubtree(
                  key: ValueKey<int>(flowState.currentStep),
                  child: TechnicianWorkFlowStepContent(
                    flowState: flowState,
                    activeFormState: activeFormState,
                    isSubmitting: isSubmitting,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<TechnicianWorkFormStepItem> _buildSteps(AppLocalizations loc) {
    return [
      TechnicianWorkFormStepItem(
        label: loc.order_details_title,
        iconPath: Images.orderProgressAssigned,
      ),
      TechnicianWorkFormStepItem(
        label: loc.technician_start_work_btn,
        iconPath: Images.orderProgressInProgress,
      ),
      TechnicianWorkFormStepItem(
        label: loc.technician_end_work_btn,
        iconPath: Images.orderProgressCompleted,
      ),
    ];
  }
}
