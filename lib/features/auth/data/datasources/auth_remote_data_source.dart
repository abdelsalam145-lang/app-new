import 'package:asemaa_elkoon/core/constants/api_endpoints.dart';
import 'package:asemaa_elkoon/core/error/app_error_messages.dart';
import 'package:asemaa_elkoon/core/error/app_exception.dart';
import 'package:asemaa_elkoon/core/network/dio_client.dart';
import 'package:asemaa_elkoon/core/services/device_metadata_service.dart';
import 'package:asemaa_elkoon/features/auth/data/models/auth_session_model.dart';
import 'package:asemaa_elkoon/features/auth/data/models/user_model.dart';
import 'package:asemaa_elkoon/features/auth/domain/entities/auth_session_entity.dart';
import 'package:asemaa_elkoon/features/auth/domain/entities/user_entity.dart';
import 'package:asemaa_elkoon/features/shared/config/app_role.dart';
import 'package:dio/dio.dart';

abstract class AuthRemoteDataSource {
  Future<UserModel> register(UserEntity params);
  Future<void> sendOtp(String phoneNumber);
  Future<AuthSessionEntity> verifyOtp(
    String phoneNumber,
    String otpCode, {
    AppRole fallbackRole,
  });
  Future<void> resendOtp(String phoneNumber);
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final Dio _dio;
  final DeviceMetadataService _deviceMetadataService;

  AuthRemoteDataSourceImpl({
    Dio? dio,
    required DeviceMetadataService deviceMetadataService,
  }) : _dio = dio ?? DioClient.instance,
       _deviceMetadataService = deviceMetadataService;

  @override
  Future<UserModel> register(UserEntity params) async {
    try {
      final response = await _dio.post(
        ApiEndpoints.register,
        data: {
          'name': params.fullName,
          'phone': _normalizePhone(params.phoneNumber),
          'city': params.city.apiValue,
          'address': params.address,
          'lat': params.lat.toString(),
          'lng': params.lng.toString(),
        },
      );
      final data = response.data['data'] as Map<String, dynamic>;
      return UserModel.fromJson(data);
    } on DioException catch (e) {
      throw AppException.fromDio(
        e,
        fallbackKey: AppErrorMessageKey.authRegister,
      );
    }
  }

  @override
  Future<void> sendOtp(String phoneNumber) async {
    try {
      final normalizedPhone = _normalizePhone(phoneNumber);
      await _dio.post(ApiEndpoints.login, data: {'phone': normalizedPhone});
    } on DioException catch (e) {
      throw AppException.fromDio(
        e,
        fallbackKey: AppErrorMessageKey.authLoginCode,
      );
    }
  }

  @override
  Future<AuthSessionEntity> verifyOtp(
    String phoneNumber,
    String otpCode, {
    AppRole fallbackRole = AppRole.user,
  }) async {
    try {
      final deviceMetadata = await _deviceMetadataService.getMetadata();
      final response = await _dio.post(
        ApiEndpoints.verifyOtp,
        data: {
          'phone': _normalizePhone(phoneNumber),
          'code': otpCode,
          // Backend expects the Firebase token in device_id and the stable
          // device UUID in fcm_token.
          'device_id': deviceMetadata.fcmToken,
          'device_type': deviceMetadata.type,
          'fcm_token': deviceMetadata.id,
        },
      );
      return AuthSessionModel.fromJson(
        response.data as Map<String, dynamic>,
        fallbackRole: fallbackRole,
      );
    } on DioException catch (e) {
      throw AppException.fromDio(
        e,
        fallbackKey: AppErrorMessageKey.authVerifyCode,
      );
    }
  }

  @override
  Future<void> resendOtp(String phoneNumber) async {
    try {
      await _dio.post(
        ApiEndpoints.resendOtp,
        data: {'phone': _normalizePhone(phoneNumber)},
      );
    } on DioException catch (e) {
      throw AppException.fromDio(
        e,
        fallbackKey: AppErrorMessageKey.authResendCode,
      );
    }
  }

  String _normalizePhone(String phoneNumber) {
    var digits = phoneNumber.replaceAll(RegExp(r'[^0-9]'), '');
    if (digits.startsWith('00966')) return digits.substring(5);
    if (digits.startsWith('966')) return digits.substring(3);
    if (digits.startsWith('05')) return digits.substring(1);
    return digits;
  }
}
