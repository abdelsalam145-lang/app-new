import 'package:asemaa_elkoon/features/home/domain/entities/order_entity.dart';
import 'package:asemaa_elkoon/features/home/presentation/utils/home_visible_orders.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('visibleHomeOrders', () {
    test('filters completed, rejected, and cancelled orders', () {
      final orders = [
        _order(id: 1, status: OrderStatus.pending),
        _order(id: 2, status: OrderStatus.complete),
        _order(id: 3, status: OrderStatus.rejected),
        _order(id: 4, status: OrderStatus.assigned),
        _order(id: 5, status: OrderStatus.cancelled),
        _order(id: 6, status: OrderStatus.needSpareParts),
      ];

      final result = visibleHomeOrders(orders);

      expect(result.map((order) => order.id), [6, 4, 1]);
    });

    test('sorts visible orders by createdAt descending with nulls last', () {
      final orders = [
        _order(
          id: 1,
          status: OrderStatus.pending,
          createdAt: DateTime(2026, 5, 18),
        ),
        _order(id: 2, status: OrderStatus.pending),
        _order(
          id: 3,
          status: OrderStatus.assigned,
          createdAt: DateTime(2026, 5, 19),
        ),
        _order(
          id: 4,
          status: OrderStatus.assigned,
          createdAt: DateTime(2026, 5, 19),
        ),
      ];

      final result = visibleHomeOrders(orders);

      expect(result.map((order) => order.id), [4, 3, 1, 2]);
    });
  });
}

OrderEntity _order({
  required int id,
  required OrderStatus status,
  DateTime? createdAt,
}) {
  return OrderEntity(
    id: id,
    category: 'Category $id',
    status: status,
    createdAt: createdAt,
  );
}
