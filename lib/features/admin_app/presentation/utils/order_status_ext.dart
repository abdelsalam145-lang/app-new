import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/features/home/domain/entities/order_entity.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';

extension OrderStatusLabel on OrderStatus {
  String label(AppLocalizations loc) {
    switch (this) {
      case OrderStatus.pending:
        return loc.under_review;
      case OrderStatus.assigned:
        return loc.assigned;
      case OrderStatus.accepted:
        return loc.accepted;
      case OrderStatus.arrived:
        return loc.arrived;
      case OrderStatus.inProgress:
        return loc.in_progress;
      case OrderStatus.complete:
        return loc.complete;
      case OrderStatus.notComplete:
        return loc.not_complete;
      case OrderStatus.needSpareParts:
        return loc.need_spare_parts;
      case OrderStatus.rejected:
        return loc.rejected;
      case OrderStatus.cancelled:
        return loc.cancelled;
    }
  }

  String badgeLabel(AppLocalizations loc) {
    if (this == OrderStatus.arrived) {
      return loc.technician_on_the_way;
    }
    return label(loc);
  }

  /// Returns (background, foreground) colors for this status.
  (Color bg, Color fg) get colors {
    switch (this) {
      case OrderStatus.assigned:
        return (AppColors.statusAssignedBg, AppColors.statusAssigned);
      case OrderStatus.accepted:
        return (AppColors.statusAcceptedBg, AppColors.statusAccepted);
      case OrderStatus.arrived:
        return (AppColors.statusArrivedBg, AppColors.statusArrived);
      case OrderStatus.inProgress:
        return (AppColors.statusInProgressBg, AppColors.statusInProgress);
      case OrderStatus.complete:
        return (AppColors.statusCompleteBg, AppColors.statusComplete);
      case OrderStatus.notComplete:
        return (AppColors.statusNotCompleteBg, AppColors.statusNotComplete);
      case OrderStatus.needSpareParts:
        return (
          AppColors.statusNeedSparePartsBg,
          AppColors.statusNeedSpareParts,
        );
      case OrderStatus.rejected:
        return (AppColors.statusRejectedBg, AppColors.statusRejected);
      case OrderStatus.pending:
        return (AppColors.statusPendingBg, AppColors.statusPending);
      case OrderStatus.cancelled:
        return (AppColors.statusCancelledBg, AppColors.statusCancelled);
    }
  }
}
