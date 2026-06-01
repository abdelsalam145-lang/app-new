import 'package:asemaa_elkoon/features/worker_app/domain/entities/technician_order_entity.dart';

abstract class TechnicianOrdersRepository {
  Future<List<TechnicianOrderEntity>> getOrders();
}
