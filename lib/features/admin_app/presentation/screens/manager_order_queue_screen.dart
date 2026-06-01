import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/features/admin_app/presentation/cubit/admin_order_cubit.dart';
import 'package:asemaa_elkoon/features/admin_app/presentation/widgets/manager_order_queue_view.dart';
import 'package:asemaa_elkoon/features/admin_app/presentation/widgets/show_manager_assign_worker_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ManagerOrderQueueScreen extends StatefulWidget {
  const ManagerOrderQueueScreen({super.key});

  @override
  State<ManagerOrderQueueScreen> createState() =>
      _ManagerOrderQueueScreenState();
}

class _ManagerOrderQueueScreenState extends State<ManagerOrderQueueScreen> {
  @override
  void initState() {
    super.initState();
    context.read<AdminOrderCubit>().loadOrders();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    SizeConfig.init(context);
  }

  @override
  Widget build(BuildContext context) {
    return ManagerOrderQueueView(
      onLoadOrders: context.read<AdminOrderCubit>().loadOrders,
      onAssignWorker: (orderId) => _showAssignWorkerSheet(context, orderId),
      onAcceptOrder: context.read<AdminOrderCubit>().acceptOrder,
      onRejectOrder: context.read<AdminOrderCubit>().rejectOrder,
    );
  }

  void _showAssignWorkerSheet(BuildContext context, int orderId) {
    showManagerAssignWorkerBottomSheet(
      context: context,
      loadWorkers: () => context.read<AdminOrderCubit>().loadAvailableWorkers(),
      onSelectWorker: (worker) {
        context.read<AdminOrderCubit>().assignWorker(orderId, worker.id);
      },
    );
  }
}
