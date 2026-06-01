import 'package:asemaa_elkoon/core/constants/api_endpoints.dart';
import 'package:asemaa_elkoon/core/error/app_error_messages.dart';
import 'package:asemaa_elkoon/core/error/app_exception.dart';
import 'package:asemaa_elkoon/features/profile/data/models/profile_model.dart';
import 'package:asemaa_elkoon/features/profile/domain/entities/update_profile_params.dart';
import 'package:dio/dio.dart';

abstract class ProfileRemoteDataSource {
  Future<ProfileModel> getProfile();
  Future<ProfileModel> updateProfile(UpdateProfileParams params);
  Future<void> deleteProfile();
  Future<void> changePhone(String changedPhone);
  Future<void> confirmChangePhone(String changedPhone, String code);
}

class ProfileRemoteDataSourceImpl implements ProfileRemoteDataSource {
  final Dio _dio;

  ProfileRemoteDataSourceImpl({required Dio dio}) : _dio = dio;

  @override
  Future<ProfileModel> getProfile() async {
    try {
      final response = await _dio.get(ApiEndpoints.profileShow);
      if (response.data == null) {
        throw AppException.localized(AppErrorMessageKey.emptyResponse);
      }
      return ProfileModel.fromJson(response.data as Map<String, dynamic>);
    } on AppException {
      rethrow;
    } on DioException catch (e) {
      throw AppException.fromDio(
        e,
        fallbackKey: AppErrorMessageKey.profileLoad,
      );
    } catch (e) {
      if (e is AppException) rethrow;
      throw AppException.localized(AppErrorMessageKey.invalidResponse);
    }
  }

  @override
  Future<ProfileModel> updateProfile(UpdateProfileParams params) async {
    try {
      final data = Map<String, dynamic>.from(
        ProfileModel.buildRequestBody(params),
      );
      final imagePath = params.imagePath?.trim() ?? '';
      if (imagePath.isNotEmpty) {
        final parts = imagePath.split(RegExp(r'[\\/]'));
        final fileName = parts.isEmpty ? 'profile.jpg' : parts.last;
        data['image'] = await MultipartFile.fromFile(
          imagePath,
          filename: fileName,
        );
      }

      final response = await _dio.post(
        ApiEndpoints.profileUpdate,
        data: FormData.fromMap(data),
      );
      return ProfileModel.fromJson(response.data as Map<String, dynamic>);
    } on AppException {
      rethrow;
    } on DioException catch (e) {
      throw AppException.fromDio(
        e,
        fallbackKey: AppErrorMessageKey.profileUpdate,
      );
    } catch (e) {
      if (e is AppException) rethrow;
      throw AppException.localized(AppErrorMessageKey.invalidResponse);
    }
  }

  @override
  Future<void> deleteProfile() async {
    try {
      // Note: Standard REST uses .delete(), but if your Laravel backend expects a POST to this route, change this to _dio.post()
      await _dio.delete(ApiEndpoints.profileDelete);
    } on AppException {
      rethrow;
    } on DioException catch (e) {
      throw AppException.fromDio(
        e,
        fallbackKey: AppErrorMessageKey.profileDelete,
      );
    } catch (_) {
      throw AppException.localized(AppErrorMessageKey.profileDelete);
    }
  }

  @override
  Future<void> changePhone(String changedPhone) async {
    try {
      await _dio.post(
        ApiEndpoints.changePhone,
        data: {'changed_phone': _normalizePhone(changedPhone)},
      );
    } on AppException {
      rethrow;
    } on DioException catch (e) {
      throw AppException.fromDio(
        e,
        fallbackKey: AppErrorMessageKey.phoneCodeSend,
      );
    } catch (_) {
      throw AppException.localized(AppErrorMessageKey.phoneCodeSend);
    }
  }

  @override
  Future<void> confirmChangePhone(String changedPhone, String code) async {
    try {
      await _dio.post(
        ApiEndpoints.confirmChangePhone,
        data: {'changed_phone': _normalizePhone(changedPhone), 'code': code},
      );
    } on AppException {
      rethrow;
    } on DioException catch (e) {
      throw AppException.fromDio(
        e,
        fallbackKey: AppErrorMessageKey.phoneCodeConfirm,
      );
    } catch (_) {
      throw AppException.localized(AppErrorMessageKey.phoneCodeConfirm);
    }
  }

  String _normalizePhone(String phoneNumber) {
    final digits = phoneNumber.replaceAll(RegExp(r'[^0-9]'), '');
    if (digits.startsWith('00966')) return digits.substring(5);
    if (digits.startsWith('966')) return digits.substring(3);
    if (digits.startsWith('05')) return digits.substring(1);
    return digits;
  }
}
