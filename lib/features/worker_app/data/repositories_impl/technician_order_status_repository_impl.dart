import 'package:asemaa_elkoon/features/worker_app/data/datasources/technician_order_status_remote_data_source.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/entities/update_technician_order_status_params.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/repositories/technician_order_status_repository.dart';

class TechnicianOrderStatusRepositoryImpl
    implements TechnicianOrderStatusRepository {
  final TechnicianOrderStatusRemoteDataSource _remoteDataSource;

  const TechnicianOrderStatusRepositoryImpl({
    required TechnicianOrderStatusRemoteDataSource remoteDataSource,
  }) : _remoteDataSource = remoteDataSource;

  @override
  Future<void> updateStatus(UpdateTechnicianOrderStatusParams params) =>
      _remoteDataSource.updateStatus(params);
}
