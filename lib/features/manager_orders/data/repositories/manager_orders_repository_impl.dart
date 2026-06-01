import 'package:asemaa_elkoon/core/error/app_error_messages.dart';
import 'package:asemaa_elkoon/core/error/app_exception.dart';
import 'package:asemaa_elkoon/features/manager_orders/data/datasources/manager_orders_remote_data_source.dart';
import 'package:asemaa_elkoon/features/manager_orders/domain/entities/manager_order_entity.dart';
import 'package:asemaa_elkoon/features/manager_orders/domain/repositories/manager_orders_repository.dart';

class ManagerOrdersRepositoryImpl implements ManagerOrdersRepository {
  final ManagerOrdersRemoteDataSource _remote;

  ManagerOrdersRepositoryImpl({required ManagerOrdersRemoteDataSource remote})
    : _remote = remote;

  @override
  Future<List<ManagerOrderEntity>> getOrders() async {
    try {
      return await _remote.getOrders();
    } on AppException {
      rethrow;
    } catch (_) {
      throw AppException.localized(AppErrorMessageKey.managerOrdersLoad);
    }
  }

  @override
  Future<List<ManagerOrderEntity>> getActiveOrders() async {
    try {
      return await _remote.getActiveOrders();
    } on AppException {
      rethrow;
    } catch (_) {
      throw AppException.localized(AppErrorMessageKey.managerOrdersLoad);
    }
  }
}
