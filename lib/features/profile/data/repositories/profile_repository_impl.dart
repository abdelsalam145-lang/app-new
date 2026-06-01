import 'package:asemaa_elkoon/core/error/app_error_messages.dart';
import 'package:asemaa_elkoon/core/error/app_exception.dart';
import 'package:asemaa_elkoon/features/auth/domain/entities/user_entity.dart';
import 'package:asemaa_elkoon/features/profile/data/datasources/profile_remote_data_source.dart';
import 'package:asemaa_elkoon/features/profile/domain/entities/update_profile_params.dart';
import 'package:asemaa_elkoon/features/profile/domain/repositories/profile_repository.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileRemoteDataSource _remoteDataSource;

  ProfileRepositoryImpl({required ProfileRemoteDataSource remoteDataSource})
    : _remoteDataSource = remoteDataSource;

  @override
  Future<UserEntity> getProfile() async {
    try {
      return await _remoteDataSource.getProfile();
    } on AppException {
      rethrow;
    } catch (_) {
      throw AppException.localized(AppErrorMessageKey.profileLoad);
    }
  }

  @override
  Future<UserEntity> updateProfile(UpdateProfileParams params) async {
    try {
      return await _remoteDataSource.updateProfile(params);
    } on AppException {
      rethrow;
    } catch (_) {
      throw AppException.localized(AppErrorMessageKey.profileUpdate);
    }
  }

  @override
  Future<void> deleteProfile() async {
    try {
      await _remoteDataSource.deleteProfile();
    } on AppException {
      rethrow;
    } catch (_) {
      throw AppException.localized(AppErrorMessageKey.profileDelete);
    }
  }

  @override
  Future<void> changePhone(String changedPhone) async {
    try {
      await _remoteDataSource.changePhone(changedPhone);
    } on AppException {
      rethrow;
    } catch (_) {
      throw AppException.localized(AppErrorMessageKey.phoneCodeSend);
    }
  }

  @override
  Future<void> confirmChangePhone(String changedPhone, String code) async {
    try {
      await _remoteDataSource.confirmChangePhone(changedPhone, code);
    } on AppException {
      rethrow;
    } catch (_) {
      throw AppException.localized(AppErrorMessageKey.phoneCodeConfirm);
    }
  }
}
