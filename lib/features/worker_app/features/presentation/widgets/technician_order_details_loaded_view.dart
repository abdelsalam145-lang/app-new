import 'package:asemaa_elkoon/features/order_details/domain/entities/order_details_entity.dart';
import 'package:asemaa_elkoon/features/order_details/presentation/widgets/order_details_content.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/cubit/technician_order_action_cubit.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/cubit/technician_order_action_state.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/widgets/technician_order_action_bar.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/utils/technician_status_label.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TechnicianOrderDetailsLoadedView extends StatelessWidget {
  final OrderDetailsEntity order;
  final int orderId;
  final Future<void> Function()? onRefresh;

  const TechnicianOrderDetailsLoadedView({
    super.key,
    required this.order,
    required this.orderId,
    this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return Column(
      children: [
        Expanded(
          child: OrderDetailsContent(
            order: order,
            showStatusStepper: false,
            showOutcomeMessages: true,
            showRejectionReason: false,
            showExecutionPhotos: true,
            showUserInfoOnElevatorTap: true,
            showTechnicianInfo: false,
            showManagerInfo: true,
            allowElevatorNumberSelection: false,
            showReviewSection: true,
            review: order.review,
            reviewSummaryTitle: loc.user_review,
            onRefresh: onRefresh,
            statusLabelBuilder: technicianOrderDetailsStatusLabel,
          ),
        ),
        BlocBuilder<TechnicianOrderActionCubit, TechnicianOrderActionState>(
          builder: (context, actionState) {
            return TechnicianOrderActionBar(
              order: order,
              orderId: orderId,
              isSubmitting: actionState is TechnicianOrderActionSubmitting,
              onSubmit: context.read<TechnicianOrderActionCubit>().submit,
            );
          },
        ),
      ],
    );
  }
}
