import 'package:asemaa_elkoon/core/constants/api_endpoints.dart';
import 'package:asemaa_elkoon/core/error/app_error_messages.dart';
import 'package:asemaa_elkoon/core/error/app_exception.dart';
import 'package:asemaa_elkoon/core/helper/map_coordinate_utils.dart';
import 'package:asemaa_elkoon/core/network/dio_client.dart';
import 'package:asemaa_elkoon/core/services/places_service.dart';
import 'package:asemaa_elkoon/features/service_request/data/models/elevator_model.dart';
import 'package:asemaa_elkoon/features/service_request/domain/entities/create_elevator_params.dart';
import 'package:asemaa_elkoon/features/service_request/domain/entities/service_request_params.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

abstract class ServiceRequestRemoteDataSource {
  Future<List<ElevatorModel>> getUserElevators();
  Future<ElevatorModel> createElevator(CreateElevatorParams params);
  Future<ElevatorModel> updateElevator(int id, CreateElevatorParams params);
  Future<void> submitRequest(ServiceRequestParams params);
}

class ServiceRequestRemoteDataSourceImpl
    implements ServiceRequestRemoteDataSource {
  final PlacesService _places = PlacesService();

  ElevatorModel _fallbackUpdatedElevator(int id, CreateElevatorParams params) {
    return ElevatorModel(
      id: id,
      elevatorNumbers: params.elevatorNumbersList,
      elevatorname: params.elevatorname,
      district: params.district,
      elevatorType: params.elevatorType,
      address: params.address,
      lat: params.lat,
      lng: params.lng,
      officialNumber: params.officialNumber,
      officialName: params.officialName,
      city: params.city,
      isSubscribed: false,
      isActive: true,
      hasActiveElevator: true,
    );
  }

  bool _needsResolvedAddress(ElevatorModel elevator) {
    return elevator.address.trim().isEmpty &&
        MapCoordinateUtils.hasUsableCoordinates(elevator.lat, elevator.lng);
  }

  Future<ElevatorModel> _resolveElevatorAddress(ElevatorModel elevator) async {
    if (!_needsResolvedAddress(elevator)) return elevator;
    final address = await _places.reverseGeocode(elevator.lat, elevator.lng);
    if (address.trim().isEmpty) {
      return elevator;
    }

    return elevator.copyWith(address: address);
  }

  Future<List<ElevatorModel>> _resolveElevatorAddresses(
    List<ElevatorModel> elevators,
  ) async {
    return Future.wait(elevators.map(_resolveElevatorAddress));
  }

  @override
  Future<List<ElevatorModel>> getUserElevators() async {
    try {
      final response = await DioClient.instance.get(ApiEndpoints.elevatorList);
      final list = (response.data['data'] as List<dynamic>? ?? []);
      final elevators = list
          .map((e) => ElevatorModel.fromJson(e as Map<String, dynamic>))
          .toList();
      return _resolveElevatorAddresses(elevators);
    } on DioException catch (e) {
      throw AppException.fromDio(
        e,
        fallbackKey: AppErrorMessageKey.elevatorsLoad,
      );
    }
  }

  @override
  Future<ElevatorModel> createElevator(CreateElevatorParams params) async {
    try {
      final payload = ElevatorModel.buildRequestBody(params);
      debugPrint(
        '[CreateElevator] Required fields -> ${params.requiredFieldsLog}',
      );
      debugPrint(
        '[CreateElevator] Optional fields -> ${params.optionalFieldsLog}',
      );
      debugPrint(
        '[CreateElevator] Sending request with payload keys: ${payload.keys.join(', ')}',
      );
      debugPrint(
        '[CreateElevator] Payload elevator_number value -> ${payload['elevator_number']}',
      );
      final response = await DioClient.instance.post(
        ApiEndpoints.createElevator,
        data: payload,
      );
      final created = ElevatorModel.fromJson(
        response.data as Map<String, dynamic>,
      );
      debugPrint(
        '[CreateElevator] Success -> id=${created.id}, elevatorNumbers=${created.elevatorNumbers.length}, addressPresent=${created.address.trim().isNotEmpty}',
      );
      return _resolveElevatorAddress(created);
    } on DioException catch (e) {
      debugPrint(
        '[CreateElevator] DioException -> statusCode=${e.response?.statusCode}, message=${e.message}',
      );
      debugPrint('[CreateElevator] Error response body -> ${e.response?.data}');
      throw AppException.fromDio(
        e,
        fallbackKey: AppErrorMessageKey.elevatorCreate,
      );
    }
  }

  @override
  Future<ElevatorModel> updateElevator(
    int id,
    CreateElevatorParams params,
  ) async {
    try {
      final payload = ElevatorModel.buildRequestBody(params);
      final response = await DioClient.instance.post(
        ApiEndpoints.updateElevatoruser(id),
        data: payload,
      );
      final data = response.data;
      if (data is Map<String, dynamic>) {
        final parsed = ElevatorModel.fromJson(data);
        final resolved = await _resolveElevatorAddress(parsed);
        if (resolved.id != null) return resolved;
      }
      return _fallbackUpdatedElevator(id, params);
    } on DioException catch (e) {
      throw AppException.fromDio(
        e,
        fallbackKey: AppErrorMessageKey.elevatorUpdate,
      );
    }
  }

  @override
  Future<void> submitRequest(ServiceRequestParams params) async {
    try {
      final elevatorNumber = params.elevatorNumber?.trim();
      final payload = {
        'category_id': params.categoryId.toString(),
        'elevator_user_id': params.elevatorId.toString(),
        if (elevatorNumber != null && elevatorNumber.isNotEmpty)
          'elevator_number': elevatorNumber,
        'desc': params.description,
        // The backend currently requires a report value on order creation.
        'report': '',
        'note': params.notes?.trim() ?? '',
        'contact_name': params.contactName,
        'contact_phone': params.contactPhone,
      };

      await DioClient.instance.post(
        ApiEndpoints.submitServiceRequest,
        data: payload,
      );
    } on DioException catch (e) {
      throw AppException.fromDio(
        e,
        fallbackKey: AppErrorMessageKey.serviceRequestSubmit,
      );
    }
  }
}
