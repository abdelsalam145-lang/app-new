import 'dart:convert';
import 'dart:developer';

import 'package:asemaa_elkoon/core/constants/api_endpoints.dart';
import 'package:asemaa_elkoon/core/error/app_error_messages.dart';
import 'package:asemaa_elkoon/core/error/app_exception.dart';
import 'package:asemaa_elkoon/core/helper/map_coordinate_utils.dart';
import 'package:asemaa_elkoon/core/network/dio_client.dart';
import 'package:asemaa_elkoon/core/services/places_service.dart';
import 'package:asemaa_elkoon/features/order_details/data/models/order_elevator_model.dart';
import 'package:asemaa_elkoon/features/order_details/data/models/order_details_model.dart';
import 'package:asemaa_elkoon/features/order_details/domain/entities/submit_order_review_params.dart';
import 'package:dio/dio.dart';

abstract class OrderDetailsRemoteDataSource {
  Future<OrderDetailsModel> getOrderDetails(int orderId);
  Future<void> cancelOrder(int orderId, {String? reason});
  Future<String> submitReview(SubmitOrderReviewParams params);
}

class OrderDetailsRemoteDataSourceImpl implements OrderDetailsRemoteDataSource {
  static const String _cancelledStatus = 'cancelled';

  final Dio _dio;
  final PlacesService _places = PlacesService();
  final String Function(int) _urlFactory;
  final String? _errorLogName;
  final bool _usePost;

  OrderDetailsRemoteDataSourceImpl({
    Dio? dio,
    String Function(int)? urlFactory,
    String? errorLogName,
    bool usePost = true,
  }) : _dio = dio ?? DioClient.instance,
       _urlFactory = urlFactory ?? ApiEndpoints.orderById,
       _errorLogName = errorLogName,
       _usePost = usePost;

  bool _needsResolvedElevatorAddress(OrderElevatorModel elevator) {
    final hasCoordinates = MapCoordinateUtils.hasUsableCoordinates(
      elevator.lat,
      elevator.lng,
    );
    return (elevator.address?.trim().isEmpty ?? true) && hasCoordinates;
  }

  Future<OrderDetailsModel> _resolveElevatorAddress(
    OrderDetailsModel order,
  ) async {
    final elevator = order.elevator;
    if (elevator is! OrderElevatorModel) return order;
    if (!_needsResolvedElevatorAddress(elevator)) return order;

    final lat = elevator.lat;
    final lng = elevator.lng;
    if (lat == null || lng == null) return order;
    final resolvedAddress = await _places.reverseGeocode(lat, lng);
    if (resolvedAddress.trim().isEmpty) return order;

    return order.copyWith(
      elevator: elevator.copyWith(address: resolvedAddress),
    );
  }

  void _logOrderDetailsError(DioException error, int orderId) {
    if (_errorLogName == null) return;

    log(
      'getOrderDetails failed for orderId=$orderId '
      'endpoint=${_urlFactory(orderId)} '
      'status=${error.response?.statusCode} '
      'response=${error.response?.data} '
      'message=${error.message}',
      name: _errorLogName,
    );
  }

  @override
  Future<String> submitReview(SubmitOrderReviewParams params) async {
    try {
      final formData = FormData.fromMap({
        'order_id': params.orderId.toString(),
        'rate': params.rate.toString(),
        'comment': params.comment.trim(),
      });

      final response = await _dio.post(ApiEndpoints.review, data: formData);

      final body = _asResponseMap(response.data);
      if (!_isSuccessfulResponse(body['status'])) {
        throw AppException(
          message:
              _extractResponseMessage(body) ??
              AppErrorMessages.resolve(AppErrorMessageKey.orderReviewSubmit),
        );
      }

      return _extractResponseMessage(body) ??
          AppErrorMessages.resolve(AppErrorMessageKey.orderReviewSubmitted);
    } on DioException catch (e) {
      throw AppException.fromDio(
        e,
        fallbackKey: AppErrorMessageKey.orderReviewSubmit,
      );
    }
  }

  @override
  Future<void> cancelOrder(int orderId, {String? reason}) async {
    try {
      final body = <String, dynamic>{'status': _cancelledStatus};
      if (reason != null && reason.trim().isNotEmpty) {
        body['reason_cancelled'] = reason.trim();
      }
      await _dio.post(ApiEndpoints.cancelOrder(orderId), data: body);
    } on DioException catch (e) {
      throw AppException.fromDio(
        e,
        fallbackKey: AppErrorMessageKey.orderCancel,
        ignoreServerMessage: true,
      );
    }
  }

  @override
  Future<OrderDetailsModel> getOrderDetails(int orderId) async {
    try {
      final parsed = await _fetchOrderDetailsFrom(
        orderId: orderId,
        urlFactory: _urlFactory,
      );
      return _resolveElevatorAddress(parsed);
    } on DioException catch (e) {
      _logOrderDetailsError(e, orderId);
      throw AppException.fromDio(
        e,
        fallbackKey: AppErrorMessageKey.orderDetailsLoad,
      );
    }
  }

  Future<OrderDetailsModel> _fetchOrderDetailsFrom({
    required int orderId,
    required String Function(int) urlFactory,
  }) async {
    final response = await (_usePost
        ? _dio.post(urlFactory(orderId))
        : _dio.get(urlFactory(orderId)));
    final body = _extractMapPayload(response.data);
    if (body == null) {
      throw AppException.localized(AppErrorMessageKey.invalidResponse);
    }
    return OrderDetailsModel.fromJson(body);
  }

  Map<String, dynamic>? _extractMapPayload(dynamic payload) {
    if (payload is String) {
      final decoded = _tryDecodeJson(payload);
      if (decoded == null) return null;
      return _extractMapPayload(decoded);
    }

    if (payload is Map<String, dynamic>) {
      return payload;
    }

    if (payload is Map) {
      return Map<String, dynamic>.from(payload);
    }

    return null;
  }

  dynamic _tryDecodeJson(String payload) {
    try {
      return jsonDecode(payload);
    } catch (_) {
      return null;
    }
  }

  Map<String, dynamic> _asResponseMap(dynamic body) {
    if (body is Map<String, dynamic>) {
      return body;
    }
    if (body is Map) {
      return Map<String, dynamic>.from(body);
    }
    return const {};
  }

  String? _extractResponseMessage(Map<String, dynamic> body) {
    final message = body['message'];
    if (message is String && message.trim().isNotEmpty) {
      return message;
    }
    return null;
  }

  bool _isSuccessfulResponse(dynamic status) {
    if (status is bool) return status;
    if (status is num) return status > 0;
    if (status is String) {
      final normalized = status.trim().toLowerCase();
      return normalized == 'success' ||
          normalized == 'ok' ||
          normalized == 'true';
    }
    return false;
  }
}
