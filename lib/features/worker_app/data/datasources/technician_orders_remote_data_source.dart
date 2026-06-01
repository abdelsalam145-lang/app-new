import 'dart:convert';
import 'dart:developer';

import 'package:asemaa_elkoon/core/constants/api_endpoints.dart';
import 'package:asemaa_elkoon/core/error/app_error_messages.dart';
import 'package:asemaa_elkoon/core/error/app_exception.dart';
import 'package:asemaa_elkoon/core/network/dio_client.dart';
import 'package:asemaa_elkoon/features/worker_app/data/datasources/technician_order_step_local_data_source.dart';
import 'package:asemaa_elkoon/features/worker_app/data/models/technician_order_model.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/entities/technician_order_entity.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/entities/technician_order_status.dart';
import 'package:dio/dio.dart';

abstract class TechnicianOrdersRemoteDataSource {
  Future<List<TechnicianOrderEntity>> getOrders();
}

class TechnicianOrdersRemoteDataSourceImpl
    implements TechnicianOrdersRemoteDataSource {
  final Dio _dio;
  final TechnicianOrderStepLocalDataSource _stepLocalDataSource;

  TechnicianOrdersRemoteDataSourceImpl({Dio? dio})
    : this.withDependencies(
        dio: dio ?? DioClient.instance,
        stepLocalDataSource: _NoopTechnicianOrderStepLocalDataSource(),
      );

  TechnicianOrdersRemoteDataSourceImpl.withDependencies({
    required Dio dio,
    required TechnicianOrderStepLocalDataSource stepLocalDataSource,
  }) : _dio = dio,
       _stepLocalDataSource = stepLocalDataSource;

  @override
  Future<List<TechnicianOrderEntity>> getOrders() {
    return _fetchOrders(ApiEndpoints.technicianOrders);
  }

  Future<List<TechnicianOrderEntity>> _fetchOrders(String endpoint) async {
    try {
      final response = await _dio.get(endpoint);
      final list = _extractListPayload(response.data);
      if (list == null) {
        _logUnexpectedPayload(endpoint, response.data);
        throw AppException.localized(AppErrorMessageKey.invalidResponse);
      }

      final orders = _mapOrders(list);
      await _syncCachedSteps(orders);
      _logLoadSuccess(endpoint, orders.length, response.data);
      return orders;
    } on DioException catch (e) {
      _logLoadError(endpoint, e);
      throw AppException.fromDio(
        e,
        fallbackKey: AppErrorMessageKey.technicianOrdersLoad,
      );
    } catch (e, stackTrace) {
      log(
        'getOrders unexpected failure endpoint=$endpoint error=$e',
        name: 'TechnicianOrdersRemoteDataSource',
        stackTrace: stackTrace,
      );
      rethrow;
    }
  }

  List<TechnicianOrderEntity> _mapOrders(List<dynamic> rawOrders) {
    return rawOrders
        .whereType<Map>()
        .map(
          (item) =>
              TechnicianOrderModel.fromJson(Map<String, dynamic>.from(item)),
        )
        .map(_applyCachedStep)
        .toList();
  }

  TechnicianOrderEntity _applyCachedStep(TechnicianOrderEntity order) {
    final cachedStatus = _stepLocalDataSource.getStep(order.id);
    if (cachedStatus == null) return order;
    return order.copyWith(status: cachedStatus);
  }

  Future<void> _syncCachedSteps(Iterable<TechnicianOrderEntity> orders) async {
    for (final order in orders) {
      await _stepLocalDataSource.saveStep(
        orderId: order.id,
        status: order.status,
      );
    }
  }

  List<dynamic>? _extractListPayload(dynamic payload) {
    if (payload is String) {
      final decoded = _tryDecodeJson(payload);
      if (decoded != null) return _extractListPayload(decoded);
      return null;
    }
    if (payload is List<dynamic>) return payload;
    if (payload is! Map<String, dynamic>) return null;

    final data = payload['data'];
    if (data is List<dynamic>) return data;
    final nestedData = _extractListPayload(data);
    if (nestedData != null) return nestedData;

    final orders = payload['orders'];
    if (orders is List<dynamic>) return orders;
    final nestedOrders = _extractListPayload(orders);
    if (nestedOrders != null) return nestedOrders;

    final result = payload['result'];
    if (result is List<dynamic>) return result;
    return _extractListPayload(result);
  }

  dynamic _tryDecodeJson(String payload) {
    try {
      return jsonDecode(payload);
    } catch (_) {
      return null;
    }
  }

  void _logUnexpectedPayload(String endpoint, dynamic payload) {
    log(
      'Unexpected technician orders payload from $endpoint: $payload',
      name: 'TechnicianOrdersRemoteDataSource',
    );
  }

  void _logLoadError(String endpoint, DioException error) {
    log(
      'getOrders failed endpoint=$endpoint '
      'status=${error.response?.statusCode} '
      'response=${error.response?.data} '
      'message=${error.message}',
      name: 'TechnicianOrdersRemoteDataSource',
    );
  }

  void _logLoadSuccess(String endpoint, int count, dynamic payload) {
    log(
      'getOrders success endpoint=$endpoint '
      'count=$count '
      'payloadType=${payload.runtimeType}',
      name: 'TechnicianOrdersRemoteDataSource',
    );
  }
}

class _NoopTechnicianOrderStepLocalDataSource
    implements TechnicianOrderStepLocalDataSource {
  @override
  TechnicianOrderStatus? getStep(int orderId) => null;

  @override
  Future<void> saveStep({
    required int orderId,
    required TechnicianOrderStatus status,
  }) async {}
}
