import 'package:asemaa_elkoon/features/order_details/domain/entities/order_details_entity.dart';

OrderDetailsStatus orderDetailsStatusFromApiValue(String? raw) {
  switch ((raw ?? '').trim().toLowerCase()) {
    case 'pending':
      return OrderDetailsStatus.pending;
    case 'assigned':
      return OrderDetailsStatus.assigned;
    case 'accepted':
      return OrderDetailsStatus.accepted;
    case 'arrived':
      return OrderDetailsStatus.arrived;
    case 'in_progress':
      return OrderDetailsStatus.inProgress;
    case 'complete':
      return OrderDetailsStatus.complete;
    case 'not_complete':
      return OrderDetailsStatus.notComplete;
    case 'need_spare_parts':
      return OrderDetailsStatus.needSpareParts;
    case 'rejected':
      return OrderDetailsStatus.rejected;
    case 'cancelled':
      return OrderDetailsStatus.cancelled;
    default:
      return OrderDetailsStatus.unknown;
  }
}
