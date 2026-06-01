import 'package:asemaa_elkoon/core/constants/api_endpoints.dart';
import 'package:asemaa_elkoon/core/error/app_error_messages.dart';
import 'package:asemaa_elkoon/core/error/app_exception.dart';
import 'package:asemaa_elkoon/core/network/dio_client.dart';
import 'package:asemaa_elkoon/features/manager_orders/data/models/manager_order_model.dart';
import 'package:asemaa_elkoon/features/manager_orders/domain/entities/manager_order_entity.dart';
import 'package:dio/dio.dart';

abstract class ManagerOrdersRemoteDataSource {
  Future<List<ManagerOrderEntity>> getOrders();
  Future<List<ManagerOrderEntity>> getActiveOrders();
}

class ManagerOrdersRemoteDataSourceImpl
    implements ManagerOrdersRemoteDataSource {
  final Dio _dio;

  ManagerOrdersRemoteDataSourceImpl({Dio? dio})
    : _dio = dio ?? DioClient.instance;

  @override
  Future<List<ManagerOrderEntity>> getOrders() async {
    return _fetchOrders(ApiEndpoints.managerOrders);
  }

  @override
  Future<List<ManagerOrderEntity>> getActiveOrders() async {
    return _fetchOrders(ApiEndpoints.managerActiveOrders);
  }

  Future<List<ManagerOrderEntity>> _fetchOrders(String endpoint) async {
    try {
      final response = await _dio.get(endpoint);
      final payload = response.data;
      final list = payload is Map<String, dynamic>
          ? payload['data'] as List<dynamic>? ?? const []
          : const <dynamic>[];

      return list
          .map((e) => ManagerOrderModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      throw AppException.fromDio(
        e,
        fallbackKey: AppErrorMessageKey.managerOrdersLoad,
      );
    }
  }
}
