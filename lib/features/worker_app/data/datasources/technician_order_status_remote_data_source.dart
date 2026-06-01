import 'package:asemaa_elkoon/core/constants/api_endpoints.dart';
import 'package:asemaa_elkoon/core/error/app_error_messages.dart';
import 'package:asemaa_elkoon/core/error/app_exception.dart';
import 'package:asemaa_elkoon/core/network/dio_client.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/entities/technician_order_status.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/entities/update_technician_order_status_params.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

abstract class TechnicianOrderStatusRemoteDataSource {
  Future<void> updateStatus(UpdateTechnicianOrderStatusParams params);
}

class TechnicianOrderStatusRemoteDataSourceImpl
    implements TechnicianOrderStatusRemoteDataSource {
  final Dio _dio;

  TechnicianOrderStatusRemoteDataSourceImpl({Dio? dio})
    : _dio = dio ?? DioClient.instance;

  @visibleForTesting
  Future<FormData> buildFormData(
    UpdateTechnicianOrderStatusParams params,
  ) async {
    final formData = FormData();
    formData.fields.add(MapEntry('order_id', params.orderId.toString()));
    formData.fields.add(MapEntry('status', params.status.toApiValue()));

    final trimmedReport = params.report?.trim() ?? '';
    if (trimmedReport.isNotEmpty) {
      formData.fields.add(MapEntry('report', trimmedReport));
    }

    final trimmedReason = params.reason?.trim() ?? '';
    if (trimmedReason.isNotEmpty) {
      final reasonKey = switch (params.status) {
        TechnicianOrderStatus.notComplete => 'reason_not_complete',
        TechnicianOrderStatus.rejected => 'reason_rejected',
        _ => 'reason',
      };
      formData.fields.add(MapEntry(reasonKey, trimmedReason));
    }

    final trimmedSpareParts = params.spareParts?.trim() ?? '';
    if (trimmedSpareParts.isNotEmpty) {
      formData.fields.add(MapEntry('spare_parts', trimmedSpareParts));
    }

    for (final file in params.imagesBefore) {
      formData.files.add(
        MapEntry(
          'before[]',
          await MultipartFile.fromFile(file.path, filename: file.fileName),
        ),
      );
    }

    for (final file in params.imagesAfter) {
      formData.files.add(
        MapEntry(
          'after[]',
          await MultipartFile.fromFile(file.path, filename: file.fileName),
        ),
      );
    }

    return formData;
  }

  @override
  Future<void> updateStatus(UpdateTechnicianOrderStatusParams params) async {
    debugPrint(
      '[DataSource] updateStatus - '
      'orderId=${params.orderId}, '
      'status=${params.status.toApiValue()}, '
      'imagesBefore=${params.imagesBefore.length}, '
      'imagesAfter=${params.imagesAfter.length}',
    );

    try {
      final formData = await buildFormData(params);

      debugPrint(
        '[DataSource] formData fields='
        '${formData.fields.map((e) => '${e.key}=${e.value}').toList()}, '
        'files=${formData.files.map((e) => e.key).toList()}, '
        'endpoint=${ApiEndpoints.technicianChangeStatus}',
      );

      final response = await _dio.post(
        ApiEndpoints.technicianChangeStatus,
        data: formData,
        options: Options(
          contentType: 'multipart/form-data',
          sendTimeout: const Duration(seconds: 60),
        ),
      );

      debugPrint(
        '[DataSource] POST success - '
        'statusCode=${response.statusCode}, data=${response.data}',
      );
    } on DioException catch (e) {
      debugPrint(
        '[DataSource] DioException - '
        'type=${e.type}, '
        'statusCode=${e.response?.statusCode}, '
        'responseData=${e.response?.data}, '
        'message=${e.message}',
      );

      throw AppException.fromDio(
        e,
        fallbackKey: AppErrorMessageKey.technicianStatusUpdate,
      );
    }
  }
}
