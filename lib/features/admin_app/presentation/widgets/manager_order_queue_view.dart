import 'package:asemaa_elkoon/features/admin_app/presentation/cubit/admin_order_cubit.dart';
import 'package:asemaa_elkoon/features/admin_app/presentation/cubit/admin_order_state.dart';
import 'package:asemaa_elkoon/features/admin_app/presentation/widgets/manager_order_queue_content.dart';
import 'package:asemaa_elkoon/features/admin_app/presentation/widgets/manager_order_queue_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ManagerOrderQueueView extends StatelessWidget {
  final Future<void> Function() onLoadOrders;
  final void Function(int orderId) onAssignWorker;
  final void Function(int orderId) onAcceptOrder;
  final void Function(int orderId) onRejectOrder;

  const ManagerOrderQueueView({
    super.key,
    required this.onLoadOrders,
    required this.onAssignWorker,
    required this.onAcceptOrder,
    required this.onRejectOrder,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const ManagerOrderQueueHeader(),
            Expanded(
              child: BlocBuilder<AdminOrderCubit, AdminOrderState>(
                builder: (context, state) => ManagerOrderQueueContent(
                  state: state,
                  onRefresh: onLoadOrders,
                  onRetry: onLoadOrders,
                  onAssignWorker: onAssignWorker,
                  onAcceptOrder: onAcceptOrder,
                  onRejectOrder: onRejectOrder,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
