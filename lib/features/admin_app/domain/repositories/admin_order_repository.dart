import 'package:asemaa_elkoon/features/admin_app/domain/entities/admin_order_entity.dart';
import 'package:asemaa_elkoon/features/admin_app/domain/entities/worker_summary_entity.dart';

abstract class AdminOrderRepository {
  Future<List<AdminOrderEntity>> getOrderQueue();
  Future<AdminOrderEntity> getOrderById(int orderId);
  Future<void> assignWorker(int orderId, int workerId);
  Future<void> acceptOrder(int orderId);
  Future<void> rejectOrder(int orderId);
  Future<List<WorkerSummaryEntity>> getAvailableWorkers();
}
