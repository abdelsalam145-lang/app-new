import 'package:asemaa_elkoon/features/admin_app/data/datasources/admin_order_remote_data_source.dart';
import 'package:asemaa_elkoon/features/admin_app/domain/entities/admin_order_entity.dart';
import 'package:asemaa_elkoon/features/admin_app/domain/entities/worker_summary_entity.dart';
import 'package:asemaa_elkoon/features/admin_app/domain/repositories/admin_order_repository.dart';

class AdminOrderRepositoryImpl implements AdminOrderRepository {
  final AdminOrderRemoteDataSource _remoteDataSource;

  const AdminOrderRepositoryImpl({
    required AdminOrderRemoteDataSource remoteDataSource,
  }) : _remoteDataSource = remoteDataSource;

  @override
  Future<List<AdminOrderEntity>> getOrderQueue() =>
      _remoteDataSource.getOrderQueue();

  @override
  Future<AdminOrderEntity> getOrderById(int orderId) =>
      _remoteDataSource.getOrderById(orderId);

  @override
  Future<void> assignWorker(int orderId, int workerId) =>
      _remoteDataSource.assignWorker(orderId, workerId);

  @override
  Future<void> acceptOrder(int orderId) =>
      _remoteDataSource.acceptOrder(orderId);

  @override
  Future<void> rejectOrder(int orderId) =>
      _remoteDataSource.rejectOrder(orderId);

  @override
  Future<List<WorkerSummaryEntity>> getAvailableWorkers() =>
      _remoteDataSource.getAvailableWorkers();
}
