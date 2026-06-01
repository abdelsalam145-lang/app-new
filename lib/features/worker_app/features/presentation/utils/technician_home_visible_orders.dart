import 'package:asemaa_elkoon/features/worker_app/domain/entities/technician_order_entity.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/entities/technician_order_status.dart';

bool isVisibleOnTechnicianHome(TechnicianOrderEntity order) {
  return order.status != TechnicianOrderStatus.complete &&
      order.status != TechnicianOrderStatus.notComplete &&
      order.status != TechnicianOrderStatus.needSpareParts &&
      order.status != TechnicianOrderStatus.cancelled;
}

int compareTechnicianOrders(
  TechnicianOrderEntity first,
  TechnicianOrderEntity second,
) {
  final priorityCompare = _priorityFor(first).compareTo(_priorityFor(second));
  if (priorityCompare != 0) return priorityCompare;

  final firstDate = first.createdAt;
  final secondDate = second.createdAt;
  if (firstDate != null && secondDate != null) {
    final dateCompare = secondDate.compareTo(firstDate);
    if (dateCompare != 0) return dateCompare;
  } else if (firstDate == null && secondDate != null) {
    return 1;
  } else if (firstDate != null && secondDate == null) {
    return -1;
  }

  return second.id.compareTo(first.id);
}

List<TechnicianOrderEntity> visibleTechnicianHomeOrders(
  List<TechnicianOrderEntity> orders,
) {
  final visibleOrders = orders.where(isVisibleOnTechnicianHome).toList();
  visibleOrders.sort(compareTechnicianOrders);
  return visibleOrders;
}

int _priorityFor(TechnicianOrderEntity order) {
  switch (order.status) {
    case TechnicianOrderStatus.arrived:
      return 0;
    case TechnicianOrderStatus.inProgress:
      return 1;
    case TechnicianOrderStatus.accepted:
      return 2;
    case TechnicianOrderStatus.assigned:
      return 3;
    case TechnicianOrderStatus.pending:
      return 4;
    case TechnicianOrderStatus.notComplete:
      return 5;
    case TechnicianOrderStatus.needSpareParts:
      return 6;
    case TechnicianOrderStatus.rejected:
      return 7;
    case TechnicianOrderStatus.cancelled:
      return 8;
    case TechnicianOrderStatus.complete:
      return 9;
  }
}
