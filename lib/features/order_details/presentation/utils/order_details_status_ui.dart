import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/features/order_details/domain/entities/order_details_entity.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';

class OrderStatusUiModel {
  final Color backgroundColor;
  final Color foregroundColor;
  final Color accentColor;
  final int progressStepIndex;

  const OrderStatusUiModel({
    required this.backgroundColor,
    required this.foregroundColor,
    required this.accentColor,
    required this.progressStepIndex,
  });
}

extension OrderDetailsStatusUi on OrderDetailsStatus {
  OrderStatusUiModel get uiModel {
    switch (this) {
      case OrderDetailsStatus.pending:
        return const OrderStatusUiModel(
          backgroundColor: AppColors.statusPendingBg,
          foregroundColor: AppColors.statusPending,
          accentColor: AppColors.primaryColor,
          progressStepIndex: -1,
        );
      case OrderDetailsStatus.assigned:
        return const OrderStatusUiModel(
          backgroundColor: AppColors.statusAssignedBg,
          foregroundColor: AppColors.statusAssigned,
          accentColor: AppColors.statusAssigned,
          progressStepIndex: 0,
        );
      case OrderDetailsStatus.accepted:
        return const OrderStatusUiModel(
          backgroundColor: AppColors.statusAcceptedBg,
          foregroundColor: AppColors.statusAccepted,
          accentColor: AppColors.statusAccepted,
          progressStepIndex: 0,
        );
      case OrderDetailsStatus.arrived:
        return const OrderStatusUiModel(
          backgroundColor: AppColors.statusArrivedBg,
          foregroundColor: AppColors.statusArrived,
          accentColor: AppColors.statusArrived,
          progressStepIndex: 1,
        );
      case OrderDetailsStatus.inProgress:
        return const OrderStatusUiModel(
          backgroundColor: AppColors.statusInProgressBg,
          foregroundColor: AppColors.statusInProgress,
          accentColor: AppColors.statusInProgress,
          progressStepIndex: 2,
        );
      case OrderDetailsStatus.complete:
        return const OrderStatusUiModel(
          backgroundColor: AppColors.statusCompleteBg,
          foregroundColor: AppColors.statusComplete,
          accentColor: AppColors.statusComplete,
          progressStepIndex: 3,
        );
      case OrderDetailsStatus.notComplete:
        return const OrderStatusUiModel(
          backgroundColor: AppColors.statusNotCompleteBg,
          foregroundColor: AppColors.statusNotComplete,
          accentColor: AppColors.statusNotComplete,
          progressStepIndex: 3,
        );
      case OrderDetailsStatus.needSpareParts:
        return const OrderStatusUiModel(
          backgroundColor: AppColors.statusNeedSparePartsBg,
          foregroundColor: AppColors.statusNeedSpareParts,
          accentColor: AppColors.statusNeedSpareParts,
          progressStepIndex: 3,
        );
      case OrderDetailsStatus.rejected:
        return const OrderStatusUiModel(
          backgroundColor: AppColors.statusRejectedBg,
          foregroundColor: AppColors.statusRejected,
          accentColor: AppColors.statusRejected,
          progressStepIndex: 3,
        );
      case OrderDetailsStatus.cancelled:
        return const OrderStatusUiModel(
          backgroundColor: AppColors.statusCancelledBg,
          foregroundColor: AppColors.statusCancelled,
          accentColor: AppColors.statusCancelled,
          progressStepIndex: -1,
        );
      case OrderDetailsStatus.unknown:
        return const OrderStatusUiModel(
          backgroundColor: AppColors.babyblue,
          foregroundColor: AppColors.primaryColor,
          accentColor: AppColors.primaryColor,
          progressStepIndex: 0,
        );
    }
  }

  String label(AppLocalizations loc) {
    switch (this) {
      case OrderDetailsStatus.pending:
        return loc.under_review;
      case OrderDetailsStatus.assigned:
        return loc.assigned;
      case OrderDetailsStatus.accepted:
        return loc.accepted;
      case OrderDetailsStatus.arrived:
        return loc.arrived;
      case OrderDetailsStatus.inProgress:
        return loc.in_progress;
      case OrderDetailsStatus.complete:
        return loc.complete;
      case OrderDetailsStatus.notComplete:
        return loc.not_complete;
      case OrderDetailsStatus.needSpareParts:
        return loc.need_spare_parts;
      case OrderDetailsStatus.rejected:
        return loc.rejected;
      case OrderDetailsStatus.cancelled:
        return loc.cancelled;
      case OrderDetailsStatus.unknown:
        return loc.status_new;
    }
  }

  String badgeLabel(AppLocalizations loc) {
    if (this == OrderDetailsStatus.arrived) {
      return loc.technician_on_the_way;
    }
    return label(loc);
  }
}
