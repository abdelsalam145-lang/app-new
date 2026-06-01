import 'dart:async';

import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/di/injection_container.dart' as di;
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/core/widgets/snack_bar/app_snack_bar.dart';
import 'package:asemaa_elkoon/features/order_details/presentation/cubit/order_details_cubit.dart';
import 'package:asemaa_elkoon/features/order_details/presentation/cubit/order_details_state.dart';
import 'package:asemaa_elkoon/features/widgets/custom_appbar.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/entities/technician_order_status.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/cubit/technician_order_action_cubit.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/cubit/technician_order_action_state.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/cubit/technician_work_flow_cubit.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/cubit/technician_work_flow_state.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/cubit/technician_work_form_cubit.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/cubit/technician_work_form_state.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/controllers/technician_media_picker_controller.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/technician_flow_tags.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/widgets/technician_work_flow_body.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/widgets/technician_work_flow_bottom_bar.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TechnicianWorkFlowScreen extends StatefulWidget {
  final int orderId;

  const TechnicianWorkFlowScreen({super.key, required this.orderId});

  static Route<TechnicianOrderStatus?> route({required int orderId}) {
    return MaterialPageRoute<TechnicianOrderStatus?>(
      builder: (_) => TechnicianWorkFlowScreen.withProviders(orderId: orderId),
    );
  }

  static Widget withProviders({required int orderId}) {
    final mediaPickerController = di.sl<TechnicianMediaPickerController>();

    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) =>
              di.sl<OrderDetailsCubit>(instanceName: technicianOrderDetailsTag)
                ..fetchOrderDetails(orderId),
        ),
        BlocProvider(create: (_) => di.sl<TechnicianOrderActionCubit>()),
        BlocProvider(
          create: (_) => TechnicianWorkFlowCubit(
            orderId: orderId,
            stepLocalDataSource: di.sl(),
          ),
        ),
        BlocProvider(
          create: (_) => TechnicianStartWorkFormCubit(
            orderId: orderId,
            draftRepository: di.sl(),
          ),
        ),
        BlocProvider(
          create: (_) => TechnicianEndWorkFormCubit(
            orderId: orderId,
            draftRepository: di.sl(),
          ),
        ),
      ],
      child: RepositoryProvider.value(
        value: mediaPickerController,
        child: TechnicianWorkFlowScreen(orderId: orderId),
      ),
    );
  }

  @override
  State<TechnicianWorkFlowScreen> createState() =>
      _TechnicianWorkFlowScreenState();
}

class _TechnicianWorkFlowScreenState extends State<TechnicianWorkFlowScreen> {
  TechnicianOrderStatus? _lastSubmittedStatus;

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    final loc = AppLocalizations.of(context)!;

    return MultiBlocListener(
      listeners: [
        BlocListener<OrderDetailsCubit, OrderDetailsState>(
          listener: (ctx, state) {
            if (state is OrderDetailsLoaded) {
              ctx.read<TechnicianWorkFlowCubit>().applyOrderStatus(
                state.order.status,
              );
            }
          },
        ),
        BlocListener<TechnicianOrderActionCubit, TechnicianOrderActionState>(
          listener: _onActionStateChanged,
        ),
      ],
      child: Builder(
        builder: (context) {
          final flowState = context.watch<TechnicianWorkFlowCubit>().state;
          final startState = context
              .watch<TechnicianStartWorkFormCubit>()
              .state;
          final endState = context.watch<TechnicianEndWorkFormCubit>().state;
          final actionState = context.watch<TechnicianOrderActionCubit>().state;
          final isSubmitting = actionState.isSubmitting;
          final activeFormState = _resolveActiveFormState(
            flowState,
            startState,
            endState,
          );

          return PopScope<TechnicianOrderStatus?>(
            canPop: false,
            onPopInvokedWithResult: (didPop, _) {
              if (didPop) return;
              _handleBack(context, flowState);
            },
            child: Scaffold(
              backgroundColor: Colors.white,
              appBar: CustomAppBar(
                onBackPressed: () => _handleBack(context, flowState),
                title: Text(
                  loc.order_details_title,
                  style: CustomFont.cairoBold(
                    color: AppColors.primaryColor,
                    fontSize: SizeConfig.h(18),
                  ),
                ),
              ),
              body: TechnicianWorkFlowBody(
                flowState: flowState,
                activeFormState: activeFormState,
                isSubmitting: isSubmitting,
              ),
              bottomNavigationBar: TechnicianWorkFlowBottomBar(
                flowState: flowState,
                activeFormState: activeFormState,
                onPrimaryAction: () =>
                    _handlePrimaryAction(context, flowState, activeFormState),
              ),
            ),
          );
        },
      ),
    );
  }

  TechnicianWorkFormState? _resolveActiveFormState(
    TechnicianWorkFlowState flowState,
    TechnicianWorkFormState startState,
    TechnicianWorkFormState endState,
  ) {
    if (flowState.isOnStartWorkStep) return startState;
    if (flowState.isOnEndWorkStep) return endState;
    return null;
  }

  void _handleBack(BuildContext context, TechnicianWorkFlowState flowState) {
    if (flowState.canGoBackInFlow) {
      context.read<TechnicianWorkFlowCubit>().previousStep();
      return;
    }
    Navigator.of(context).pop(_lastSubmittedStatus);
  }

  void _handlePrimaryAction(
    BuildContext context,
    TechnicianWorkFlowState flowState,
    TechnicianWorkFormState? activeFormState,
  ) {
    if (flowState.isOnDetailsStep) {
      context.read<TechnicianWorkFlowCubit>().nextStep();
      return;
    }

    if (flowState.isOnStartWorkStep &&
        flowState.maxReachedStep >= TechnicianWorkFlowStep.endWork.index) {
      context.read<TechnicianWorkFlowCubit>().nextStep();
      return;
    }

    final formCubit = _activeFormCubit(context, flowState);
    if (formCubit == null || activeFormState == null) return;

    final validationError = formCubit.validateForSubmission();
    if (validationError != null) {
      AppSnackBar.error(
        context,
        _validationMessage(AppLocalizations.of(context)!, validationError),
      );
      return;
    }

    context.read<TechnicianOrderActionCubit>().submit(
      formCubit.buildSubmissionParams(),
    );
  }

  TechnicianWorkFormCubit? _activeFormCubit(
    BuildContext context,
    TechnicianWorkFlowState flowState,
  ) {
    if (flowState.isOnStartWorkStep) {
      return context.read<TechnicianStartWorkFormCubit>();
    }
    if (flowState.isOnEndWorkStep) {
      return context.read<TechnicianEndWorkFormCubit>();
    }
    return null;
  }

  void _onActionStateChanged(
    BuildContext context,
    TechnicianOrderActionState state,
  ) {
    if (state is TechnicianOrderActionFailure) {
      final loc = AppLocalizations.of(context)!;
      AppSnackBar.error(context, loc.error_technician_status_update_message);
      context.read<TechnicianOrderActionCubit>().reset();
      return;
    }

    if (state is! TechnicianOrderActionSuccess) return;

    _lastSubmittedStatus = state.status;

    if (state.status == TechnicianOrderStatus.inProgress) {
      final flowCubit = context.read<TechnicianWorkFlowCubit>();
      unawaited(flowCubit.advanceToEndWork());
      context.read<OrderDetailsCubit>().fetchOrderDetails(widget.orderId);
      context.read<TechnicianOrderActionCubit>().reset();
      return;
    }

    if (state.status == TechnicianOrderStatus.complete ||
        state.status == TechnicianOrderStatus.notComplete ||
        state.status == TechnicianOrderStatus.needSpareParts ||
        state.status == TechnicianOrderStatus.cancelled) {
      final flowCubit = context.read<TechnicianWorkFlowCubit>();
      final startFormCubit = context.read<TechnicianStartWorkFormCubit>();
      final endFormCubit = context.read<TechnicianEndWorkFormCubit>();
      unawaited(startFormCubit.clearDraft());
      unawaited(endFormCubit.clearDraft());
      unawaited(flowCubit.clearCachedStep());
      Navigator.of(context).pop(state.status);
      return;
    }

    context.read<TechnicianOrderActionCubit>().reset();
  }

  String _validationMessage(
    AppLocalizations loc,
    TechnicianWorkFormValidationError error,
  ) {
    switch (error) {
      case TechnicianWorkFormValidationError.mediaRequired:
        return loc.technician_photo_required;
      case TechnicianWorkFormValidationError.outcomeRequired:
      case TechnicianWorkFormValidationError.reportRequired:
      case TechnicianWorkFormValidationError.reasonRequired:
      case TechnicianWorkFormValidationError.sparePartsRequired:
        return loc.validation_required;
    }
  }
}
