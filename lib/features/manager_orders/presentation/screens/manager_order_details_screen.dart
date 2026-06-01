import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/constants/theme/app_button_styles.dart';
import 'package:asemaa_elkoon/core/di/injection_container.dart' as di;
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/features/order_details/domain/entities/order_details_entity.dart';
import 'package:asemaa_elkoon/features/order_details/presentation/cubit/order_details_cubit.dart';
import 'package:asemaa_elkoon/features/order_details/presentation/cubit/order_details_state.dart';
import 'package:asemaa_elkoon/features/order_details/presentation/widgets/order_details_content.dart';
import 'package:asemaa_elkoon/features/order_details/presentation/widgets/order_details_error_view.dart';
import 'package:asemaa_elkoon/features/order_details/presentation/widgets/order_details_skeleton.dart';
import 'package:asemaa_elkoon/features/manager_orders/presentation/screens/assign_technician_screen.dart';
import 'package:asemaa_elkoon/features/widgets/custom_appbar.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ManagerOrderDetailsScreen extends StatelessWidget {
  final int orderId;
  final String managerCity;

  const ManagerOrderDetailsScreen({
    super.key,
    required this.orderId,
    required this.managerCity,
  });

  static const _kTag = 'managerOrderDetails';

  static Route<bool> route({
    required int orderId,
    required String managerCity,
  }) {
    return MaterialPageRoute<bool>(
      builder: (_) => BlocProvider(
        create: (_) =>
            di.sl<OrderDetailsCubit>(instanceName: _kTag)
              ..fetchOrderDetails(orderId),
        child: ManagerOrderDetailsScreen(
          orderId: orderId,
          managerCity: managerCity,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    final loc = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        title: Text(
          loc.order_details_title,
          style: CustomFont.cairoBold(
            color: AppColors.primaryColor,
            fontSize: SizeConfig.h(18),
          ),
        ),
        onBackPressed: () => Navigator.of(context).maybePop(false),
      ),
      body: BlocBuilder<OrderDetailsCubit, OrderDetailsState>(
        builder: (context, state) {
          if (state is OrderDetailsLoading) {
            return const OrderDetailsSkeleton();
          }

          if (state is OrderDetailsError) {
            return OrderDetailsErrorView(
              message: state.message,
              showRetry: state.canRetry,
              onRetry: () =>
                  context.read<OrderDetailsCubit>().fetchOrderDetails(orderId),
            );
          }

          if (state is OrderDetailsLoaded) {
            return OrderDetailsContent(
              order: state.order,
              showStatusStepper: false,
              showOutcomeMessages: true,
              showExecutionPhotos: true,
              showUserInfoOnElevatorTap: true,
              allowElevatorNumberSelection: false,
              showReviewSection: true,
              review: state.order.review,
              reviewSummaryTitle: loc.user_review,
              onRefresh: () => context
                  .read<OrderDetailsCubit>()
                  .fetchOrderDetails(orderId, showLoading: false),
            );
          }

          return const SizedBox.shrink();
        },
      ),
      bottomNavigationBar: BlocBuilder<OrderDetailsCubit, OrderDetailsState>(
        builder: (context, state) {
          if (state is! OrderDetailsLoaded) return const SizedBox.shrink();
          if (!_shouldShowAssignBar(state.order)) {
            return const SizedBox.shrink();
          }
          return _AssignTechnicianBar(
            order: state.order,
            orderId: orderId,
            managerCity: managerCity,
            onAssigned: () => Navigator.of(context).pop(true),
          );
        },
      ),
    );
  }

  bool _shouldShowAssignBar(OrderDetailsEntity order) {
    if (order.status == OrderDetailsStatus.complete ||
        order.status == OrderDetailsStatus.needSpareParts ||
        order.status == OrderDetailsStatus.inProgress ||
        order.status == OrderDetailsStatus.arrived ||
        order.status == OrderDetailsStatus.accepted ||
        order.status == OrderDetailsStatus.assigned) {
      return false;
    }

    final hasReassignmentHistory =
        _isReassignmentStatus(order.status) ||
        _hasText(order.reasonRejected) ||
        _hasText(order.reasonNotComplete) ||
        order.hasBeforeMedia ||
        order.hasAfterMedia;

    if (hasReassignmentHistory) {
      return true;
    }

    return order.status == OrderDetailsStatus.pending && !order.hasTechnicianId;
  }

  bool _hasText(String? value) => value?.trim().isNotEmpty ?? false;

  bool _isReassignmentStatus(OrderDetailsStatus status) {
    return status == OrderDetailsStatus.rejected ||
        status == OrderDetailsStatus.notComplete;
  }
}

class _AssignTechnicianBar extends StatelessWidget {
  final OrderDetailsEntity order;
  final int orderId;
  final String managerCity;
  final VoidCallback onAssigned;

  const _AssignTechnicianBar({
    required this.order,
    required this.orderId,
    required this.managerCity,
    required this.onAssigned,
  });

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          SizeConfig.w(20),
          SizeConfig.h(8),
          SizeConfig.w(20),
          SizeConfig.h(16),
        ),
        child: ElevatedButton(
          onPressed: () => _openPicker(context),
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primaryColor,
            elevation: 0,
            minimumSize: Size.fromHeight(SizeConfig.h(52)),
            shape: AppButtonStyles.roundedShape(),
          ),
          child: Text(
            _isReassignmentStatus(order.status) || order.hasTechnicianId
                ? loc.manager_change_technician
                : loc.manager_assign_technician,
            style: CustomFont.cairoBold(
              fontSize: SizeConfig.h(16),
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _openPicker(BuildContext context) async {
    final result = await Navigator.of(context).push<bool>(
      AssignTechnicianScreen.route(orderId: orderId, managerCity: managerCity),
    );
    if (result == true && context.mounted) {
      onAssigned();
    }
  }

  bool _isReassignmentStatus(OrderDetailsStatus status) {
    return status == OrderDetailsStatus.rejected ||
        status == OrderDetailsStatus.notComplete;
  }
}
