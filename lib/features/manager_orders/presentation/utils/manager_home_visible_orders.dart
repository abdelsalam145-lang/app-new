import 'package:asemaa_elkoon/features/home/domain/entities/order_entity.dart';
import 'package:asemaa_elkoon/features/manager_orders/domain/entities/manager_order_entity.dart';

bool isVisibleOnManagerHome(ManagerOrderEntity order) {
  return order.status != OrderStatus.complete &&
      order.status != OrderStatus.cancelled;
}

int compareManagerHomeOrders(
  ManagerOrderEntity first,
  ManagerOrderEntity second,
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

List<ManagerOrderEntity> visibleManagerHomeOrders(
  List<ManagerOrderEntity> orders,
) {
  final visibleOrders = orders.where(isVisibleOnManagerHome).toList();
  visibleOrders.sort(compareManagerHomeOrders);
  return visibleOrders;
}

int _priorityFor(ManagerOrderEntity order) {
  switch (order.status) {
    case OrderStatus.pending:
      return 0;
    case OrderStatus.notComplete:
      return 1;
    case OrderStatus.needSpareParts:
      return 2;
    case OrderStatus.rejected:
      return 3;
    case OrderStatus.assigned:
      return 4;
    case OrderStatus.accepted:
      return 5;
    case OrderStatus.arrived:
      return 6;
    case OrderStatus.inProgress:
      return 7;
    case OrderStatus.complete:
      return 8;
    case OrderStatus.cancelled:
      return 9;
  }
}
