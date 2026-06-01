import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/core/widgets/something_went_wrong.dart';
import 'package:asemaa_elkoon/features/admin_app/presentation/cubit/admin_order_state.dart';
import 'package:asemaa_elkoon/features/admin_app/presentation/utils/manager_order_state_x.dart';
import 'package:asemaa_elkoon/features/admin_app/presentation/widgets/admin_order_card.dart';
import 'package:asemaa_elkoon/features/admin_app/presentation/widgets/manager_order_queue_skeleton.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';

class ManagerOrderQueueContent extends StatelessWidget {
  final AdminOrderState state;
  final Future<void> Function() onRefresh;
  final Future<void> Function() onRetry;
  final void Function(int orderId) onAssignWorker;
  final void Function(int orderId) onAcceptOrder;
  final void Function(int orderId) onRejectOrder;

  const ManagerOrderQueueContent({
    super.key,
    required this.state,
    required this.onRefresh,
    required this.onRetry,
    required this.onAssignWorker,
    required this.onAcceptOrder,
    required this.onRejectOrder,
  });

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    if (state.isLoading) {
      return const ManagerOrderQueueSkeleton();
    }

    final errorMessage = state.displayErrorMessage;
    if (errorMessage != null) {
      return SomethingWentWrong(message: errorMessage, onRetry: onRetry);
    }

    final orders = state.visibleOrders;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: EdgeInsets.fromLTRB(
            SizeConfig.w(20),
            SizeConfig.h(16),
            SizeConfig.w(20),
            SizeConfig.h(8),
          ),
          child: _SectionTitle(
            title: loc.manager_latest_orders,
            count: orders.length,
          ),
        ),
        if (orders.isEmpty)
          Expanded(
            child: Center(
              child: Text(
                loc.manager_no_orders,
                style: CustomFont.cairoMedium(
                  fontSize: SizeConfig.h(15),
                  color: AppColors.mutedTextColor,
                ),
              ),
            ),
          )
        else
          Expanded(
            child: RefreshIndicator(
              onRefresh: onRefresh,
              child: ListView.separated(
                padding: EdgeInsets.symmetric(
                  horizontal: SizeConfig.w(20),
                  vertical: SizeConfig.h(8),
                ),
                itemCount: orders.length,
                separatorBuilder: (_, _) => SizedBox(height: SizeConfig.h(12)),
                itemBuilder: (context, index) {
                  final order = orders[index];
                  final isProcessing =
                      state.isAcceptingOrder(order.id) ||
                      state.isRejectingOrder(order.id);

                  return AdminOrderCard(
                    order: order,
                    isProcessing: isProcessing,
                    onAssignWorker: () => onAssignWorker(order.id),
                    onAccept: () => onAcceptOrder(order.id),
                    onReject: () => onRejectOrder(order.id),
                  );
                },
              ),
            ),
          ),
      ],
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;
  final int count;

  const _SectionTitle({required this.title, required this.count});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          title,
          style: CustomFont.cairoBold(
            fontSize: SizeConfig.h(18),
            color: AppColors.onSurfaceColor,
          ),
        ),
        SizedBox(width: SizeConfig.w(8)),
        if (count > 0)
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: SizeConfig.w(8),
              vertical: SizeConfig.h(2),
            ),
            decoration: BoxDecoration(
              color: AppColors.primaryColor,
              borderRadius: BorderRadius.circular(SizeConfig.w(999)),
            ),
            child: Text(
              '$count',
              style: CustomFont.cairoBold(
                fontSize: SizeConfig.h(12),
                color: Colors.white,
              ),
            ),
          ),
      ],
    );
  }
}
