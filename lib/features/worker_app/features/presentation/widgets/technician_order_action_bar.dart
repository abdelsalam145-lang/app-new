import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/features/order_details/domain/entities/order_details_entity.dart';
import 'package:asemaa_elkoon/features/order_details/presentation/cubit/order_details_cubit.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/entities/technician_order_status.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/entities/update_technician_order_status_params.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/screens/technician_work_flow_screen.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/utils/technician_order_actions.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/widgets/reject_reason_sheet.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/widgets/technician_action_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TechnicianOrderActionBar extends StatelessWidget {
  final OrderDetailsEntity order;
  final int orderId;
  final bool isSubmitting;
  final ValueChanged<UpdateTechnicianOrderStatusParams> onSubmit;

  const TechnicianOrderActionBar({
    super.key,
    required this.order,
    required this.orderId,
    required this.isSubmitting,
    required this.onSubmit,
  });

  @override
  Widget build(BuildContext context) {
    final actions = technicianOrderActionsFor(order.status);
    if (actions.isEmpty) return const SizedBox.shrink();

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          SizeConfig.w(20),
          SizeConfig.h(8),
          SizeConfig.w(20),
          SizeConfig.h(16),
        ),
        child: isSubmitting
            ? const Center(child: CircularProgressIndicator())
            : actions.length == 1
            ? TechnicianActionButton(
                action: actions.first,
                onPressed: () => _handleTap(context, actions.first),
              )
            : Row(
                children: [
                  for (var index = 0; index < actions.length; index++) ...[
                    Expanded(
                      child: TechnicianActionButton(
                        action: actions[index],
                        onPressed: () => _handleTap(context, actions[index]),
                      ),
                    ),
                    if (index < actions.length - 1)
                      SizedBox(width: SizeConfig.w(12)),
                  ],
                ],
              ),
      ),
    );
  }

  Future<void> _handleTap(
    BuildContext context,
    TechnicianOrderAction action,
  ) async {
    switch (action.actionType) {
      case TechnicianOrderActionType.direct:
        onSubmit(
          UpdateTechnicianOrderStatusParams(
            orderId: orderId,
            status: action.targetStatus,
          ),
        );

      case TechnicianOrderActionType.rejectWithReason:
        await _showRejectSheet(context, action.targetStatus);

      case TechnicianOrderActionType.startWork:
      case TechnicianOrderActionType.endWork:
        await _launchWorkFlow(context);
    }
  }

  Future<void> _launchWorkFlow(BuildContext context) async {
    final result = await Navigator.of(context).push<TechnicianOrderStatus?>(
      TechnicianWorkFlowScreen.route(orderId: orderId),
    );
    if (result == null || !context.mounted) return;
    if (_shouldCloseDetailsScreen(result)) {
      Navigator.of(context).pop(true);
      return;
    }
    context.read<OrderDetailsCubit>().fetchOrderDetails(orderId);
  }

  Future<void> _showRejectSheet(
    BuildContext context,
    TechnicianOrderStatus targetStatus,
  ) async {
    String? reason;

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(SizeConfig.w(20)),
        ),
      ),
      builder: (_) => RejectReasonSheet(onConfirm: (r) => reason = r),
    );

    debugPrint(
      '[ActionBar] _showRejectSheet — captured reason="$reason", mounted=${context.mounted}',
    );
    if (reason == null || !context.mounted) return;

    onSubmit(
      UpdateTechnicianOrderStatusParams(
        orderId: orderId,
        status: targetStatus,
        reason: reason,
      ),
    );
  }

  bool _shouldCloseDetailsScreen(TechnicianOrderStatus status) {
    return status == TechnicianOrderStatus.complete ||
        status == TechnicianOrderStatus.notComplete ||
        status == TechnicianOrderStatus.needSpareParts ||
        status == TechnicianOrderStatus.rejected ||
        status == TechnicianOrderStatus.cancelled;
  }
}
