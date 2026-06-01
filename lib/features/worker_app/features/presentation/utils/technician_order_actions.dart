import 'package:asemaa_elkoon/features/order_details/domain/entities/order_details_entity.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/entities/technician_order_status.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';

enum TechnicianOrderActionType { direct, startWork, endWork, rejectWithReason }

class TechnicianOrderAction {
  final TechnicianOrderStatus targetStatus;
  final TechnicianOrderActionType actionType;
  final bool isPrimary;
  final String Function(AppLocalizations) label;

  const TechnicianOrderAction({
    required this.targetStatus,
    required this.actionType,
    required this.isPrimary,
    required this.label,
  });
}

List<TechnicianOrderAction> technicianOrderActionsFor(
  OrderDetailsStatus status,
) {
  switch (status) {
    case OrderDetailsStatus.assigned:
      return [
        TechnicianOrderAction(
          targetStatus: TechnicianOrderStatus.accepted,
          actionType: TechnicianOrderActionType.direct,
          isPrimary: true,
          label: (loc) => loc.technician_accept,
        ),
        TechnicianOrderAction(
          targetStatus: TechnicianOrderStatus.rejected,
          actionType: TechnicianOrderActionType.rejectWithReason,
          isPrimary: false,
          label: (loc) => loc.technician_reject,
        ),
      ];
    case OrderDetailsStatus.accepted:
      return [
        TechnicianOrderAction(
          targetStatus: TechnicianOrderStatus.arrived,
          actionType: TechnicianOrderActionType.direct,
          isPrimary: true,
          label: (loc) => loc.technician_on_the_way,
        ),
      ];
    case OrderDetailsStatus.arrived:
      return [
        TechnicianOrderAction(
          targetStatus: TechnicianOrderStatus.inProgress,
          actionType: TechnicianOrderActionType.startWork,
          isPrimary: true,
          label: (loc) => loc.technician_start_work_btn,
        ),
      ];
    case OrderDetailsStatus.inProgress:
      return [
        TechnicianOrderAction(
          targetStatus: TechnicianOrderStatus.complete,
          actionType: TechnicianOrderActionType.endWork,
          isPrimary: true,
          label: (loc) => loc.technician_end_work_btn,
        ),
      ];
    default:
      return const [];
  }
}
