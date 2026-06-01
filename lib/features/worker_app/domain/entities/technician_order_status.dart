import 'package:asemaa_elkoon/features/home/domain/entities/order_entity.dart';

enum TechnicianOrderStatus {
  pending,
  assigned,
  accepted,
  arrived,
  inProgress,
  complete,
  notComplete,
  needSpareParts,
  rejected,
  cancelled,
}

TechnicianOrderStatus? technicianOrderStatusFromApiValue(String? raw) {
  switch ((raw ?? '').trim().toLowerCase()) {
    case 'pending':
      return TechnicianOrderStatus.pending;
    case 'assigned':
      return TechnicianOrderStatus.assigned;
    case 'accepted':
      return TechnicianOrderStatus.accepted;
    case 'arrived':
      return TechnicianOrderStatus.arrived;
    case 'in_progress':
      return TechnicianOrderStatus.inProgress;
    case 'complete':
      return TechnicianOrderStatus.complete;
    case 'not_complete':
      return TechnicianOrderStatus.notComplete;
    case 'need_spare_parts':
      return TechnicianOrderStatus.needSpareParts;
    case 'rejected':
      return TechnicianOrderStatus.rejected;
    case 'cancelled':
      return TechnicianOrderStatus.cancelled;
    default:
      return null;
  }
}

extension TechnicianOrderStatusX on TechnicianOrderStatus {
  OrderStatus toOrderStatus() {
    switch (this) {
      case TechnicianOrderStatus.pending:
        return OrderStatus.pending;
      case TechnicianOrderStatus.assigned:
        return OrderStatus.assigned;
      case TechnicianOrderStatus.accepted:
        return OrderStatus.accepted;
      case TechnicianOrderStatus.arrived:
        return OrderStatus.arrived;
      case TechnicianOrderStatus.inProgress:
        return OrderStatus.inProgress;
      case TechnicianOrderStatus.complete:
        return OrderStatus.complete;
      case TechnicianOrderStatus.notComplete:
        return OrderStatus.notComplete;
      case TechnicianOrderStatus.needSpareParts:
        return OrderStatus.needSpareParts;
      case TechnicianOrderStatus.rejected:
        return OrderStatus.rejected;
      case TechnicianOrderStatus.cancelled:
        return OrderStatus.cancelled;
    }
  }

  String toApiValue() {
    switch (this) {
      case TechnicianOrderStatus.inProgress:
        return 'in_progress';
      case TechnicianOrderStatus.notComplete:
        return 'not_complete';
      case TechnicianOrderStatus.needSpareParts:
        return 'need_spare_parts';
      case TechnicianOrderStatus.cancelled:
        return 'cancelled';
      default:
        return name;
    }
  }
}
