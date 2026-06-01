import 'package:asemaa_elkoon/features/order_details/presentation/cubit/order_details_cubit.dart';
import 'package:asemaa_elkoon/features/order_details/presentation/cubit/order_details_state.dart';
import 'package:asemaa_elkoon/features/order_details/presentation/widgets/order_details_content.dart';
import 'package:asemaa_elkoon/features/order_details/presentation/widgets/order_details_error_view.dart';
import 'package:asemaa_elkoon/features/order_details/presentation/widgets/order_details_skeleton.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/cubit/technician_work_flow_cubit.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/utils/technician_status_label.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TechnicianOrderDetailsStepView extends StatelessWidget {
  const TechnicianOrderDetailsStepView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OrderDetailsCubit, OrderDetailsState>(
      builder: (context, state) {
        if (state is OrderDetailsLoading) {
          return const OrderDetailsSkeleton();
        }
        if (state is OrderDetailsError) {
          return OrderDetailsErrorView(
            message: state.message,
            showRetry: state.canRetry,
            onRetry: () {
              final orderId = context
                  .read<TechnicianWorkFlowCubit>()
                  .state
                  .orderId;
              context.read<OrderDetailsCubit>().fetchOrderDetails(orderId);
            },
          );
        }
        if (state is OrderDetailsLoaded) {
          final orderId = context.read<TechnicianWorkFlowCubit>().state.orderId;
          return OrderDetailsContent(
            order: state.order,
            showStatusStepper: false,
            showOutcomeMessages: true,
            showRejectionReason: false,
            showExecutionPhotos: true,
            showUserInfoOnElevatorTap: true,
            showTechnicianInfo: false,
            allowElevatorNumberSelection: false,
            onRefresh: () => context
                .read<OrderDetailsCubit>()
                .fetchOrderDetails(orderId, showLoading: false),
            statusLabelBuilder: technicianOrderDetailsStatusLabel,
          );
        }
        return const SizedBox.shrink();
      },
    );
  }
}
