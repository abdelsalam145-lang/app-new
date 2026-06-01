import 'dart:developer';

import 'package:asemaa_elkoon/core/error/app_error_messages.dart';
import 'package:asemaa_elkoon/core/error/app_exception.dart';
import 'package:asemaa_elkoon/features/worker_app/data/datasources/technician_orders_remote_data_source.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/entities/technician_order_entity.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/repositories/technician_orders_repository.dart';

class TechnicianOrdersRepositoryImpl implements TechnicianOrdersRepository {
  final TechnicianOrdersRemoteDataSource _remote;

  TechnicianOrdersRepositoryImpl({
    required TechnicianOrdersRemoteDataSource remote,
  }) : _remote = remote;

  @override
  Future<List<TechnicianOrderEntity>> getOrders() async {
    try {
      return await _remote.getOrders();
    } on AppException {
      rethrow;
    } catch (e, stackTrace) {
      log(
        'TechnicianOrdersRepositoryImpl.getOrders unexpected error=$e',
        name: 'TechnicianOrdersRepository',
        stackTrace: stackTrace,
      );
      throw AppException.localized(AppErrorMessageKey.technicianOrdersLoad);
    }
  }
}
