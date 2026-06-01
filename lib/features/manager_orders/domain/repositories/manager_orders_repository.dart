import 'package:asemaa_elkoon/features/manager_orders/domain/entities/manager_order_entity.dart';

abstract class ManagerOrdersRepository {
  Future<List<ManagerOrderEntity>> getOrders();
  Future<List<ManagerOrderEntity>> getActiveOrders();
}
