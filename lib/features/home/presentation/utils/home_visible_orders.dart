import 'package:asemaa_elkoon/features/home/domain/entities/order_entity.dart';

bool isVisibleOnHome(OrderEntity order) {
  return order.status != OrderStatus.complete &&
      order.status != OrderStatus.rejected &&
      order.status != OrderStatus.cancelled;
}

int compareHomeOrders(OrderEntity first, OrderEntity second) {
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

List<OrderEntity> visibleHomeOrders(List<OrderEntity> orders) {
  final visibleOrders = orders.where(isVisibleOnHome).toList();
  visibleOrders.sort(compareHomeOrders);
  return List<OrderEntity>.unmodifiable(visibleOrders);
}
