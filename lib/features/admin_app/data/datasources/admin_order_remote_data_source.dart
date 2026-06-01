import 'package:asemaa_elkoon/core/constants/api_endpoints.dart';
import 'package:asemaa_elkoon/core/error/app_error_messages.dart';
import 'package:asemaa_elkoon/core/error/app_exception.dart';
import 'package:asemaa_elkoon/core/network/dio_client.dart';
import 'package:asemaa_elkoon/features/admin_app/data/models/admin_order_model.dart';
import 'package:asemaa_elkoon/features/admin_app/data/models/worker_summary_model.dart';
import 'package:asemaa_elkoon/features/admin_app/domain/entities/admin_order_entity.dart';
import 'package:asemaa_elkoon/features/admin_app/domain/entities/worker_summary_entity.dart';
import 'package:dio/dio.dart';

abstract class AdminOrderRemoteDataSource {
  Future<List<AdminOrderEntity>> getOrderQueue();
  Future<AdminOrderEntity> getOrderById(int orderId);
  Future<void> assignWorker(int orderId, int technicianId);
  Future<void> acceptOrder(int orderId);
  Future<void> rejectOrder(int orderId);
  Future<List<WorkerSummaryEntity>> getAvailableWorkers();
}

class AdminOrderRemoteDataSourceImpl implements AdminOrderRemoteDataSource {
  final Dio _dio;

  AdminOrderRemoteDataSourceImpl({Dio? dio}) : _dio = dio ?? DioClient.instance;

  @override
  Future<List<AdminOrderEntity>> getOrderQueue() async {
    try {
      final response = await _dio.get(ApiEndpoints.adminOrders);
      final list = response.data['data'] as List<dynamic>;
      return list
          .map((e) => AdminOrderModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      throw AppException.fromDio(
        e,
        fallbackKey: AppErrorMessageKey.managerOrdersLoad,
      );
    }
  }

  @override
  Future<AdminOrderEntity> getOrderById(int orderId) async {
    try {
      final response = await _dio.get(ApiEndpoints.adminOrderById(orderId));
      return AdminOrderModel.fromJson(
        response.data['data'] as Map<String, dynamic>,
      );
    } on DioException catch (e) {
      throw AppException.fromDio(
        e,
        fallbackKey: AppErrorMessageKey.orderDetailsLoad,
      );
    }
  }

  @override
  Future<void> assignWorker(int orderId, int technicianId) async {
    try {
      await _dio.patch(
        ApiEndpoints.adminAssignTechnician(orderId),
        data: {'technician_id': technicianId},
      );
    } on DioException catch (e) {
      throw AppException.fromDio(
        e,
        fallbackKey: AppErrorMessageKey.managerAssignTechnician,
      );
    }
  }

  @override
  Future<void> acceptOrder(int orderId) async {
    try {
      await _dio.post(ApiEndpoints.adminAcceptOrder(orderId));
    } on DioException catch (e) {
      throw AppException.fromDio(
        e,
        fallbackKey: AppErrorMessageKey.managerAcceptOrder,
      );
    }
  }

  @override
  Future<void> rejectOrder(int orderId) async {
    try {
      await _dio.post(ApiEndpoints.adminRejectOrder(orderId));
    } on DioException catch (e) {
      throw AppException.fromDio(
        e,
        fallbackKey: AppErrorMessageKey.managerRejectOrder,
      );
    }
  }

  @override
  Future<List<WorkerSummaryEntity>> getAvailableWorkers() async {
    try {
      final response = await _dio.get(ApiEndpoints.adminTechnicianList);
      final list = response.data['data'] as List<dynamic>? ?? const [];

      return list
          .whereType<Map>()
          .map(
            (item) =>
                WorkerSummaryModel.fromJson(Map<String, dynamic>.from(item)),
          )
          .toList();
    } on DioException catch (e) {
      throw AppException.fromDio(
        e,
        fallbackKey: AppErrorMessageKey.managerTechniciansLoad,
      );
    }
  }
}
