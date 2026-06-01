import 'package:asemaa_elkoon/core/network/dio_client.dart';
import 'package:asemaa_elkoon/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:asemaa_elkoon/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:asemaa_elkoon/features/auth/domain/entities/auth_session_entity.dart';
import 'package:asemaa_elkoon/features/auth/domain/entities/user_entity.dart';
import 'package:asemaa_elkoon/features/auth/domain/repos/auth_repositery.dart';
import 'package:asemaa_elkoon/features/shared/config/app_config.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _remoteDataSource;
  final AuthLocalDataSource _localDataSource;
  final AppConfig _config;

  const AuthRepositoryImpl({
    required AuthRemoteDataSource remoteDataSource,
    required AuthLocalDataSource localDataSource,
    required AppConfig config,
  }) : _remoteDataSource = remoteDataSource,
       _localDataSource = localDataSource,
       _config = config;

  @override
  Future<UserEntity> register(UserEntity params) =>
      _remoteDataSource.register(params);

  @override
  Future<void> sendOtp(String phoneNumber) =>
      _remoteDataSource.sendOtp(phoneNumber);

  @override
  Future<AuthSessionEntity> verifyOtp(
    String phoneNumber,
    String otpCode,
  ) async {
    final session = await _remoteDataSource.verifyOtp(
      phoneNumber,
      otpCode,
      fallbackRole: _config.primaryRole,
    );
    await _localDataSource.saveToken(session.token);
    await _localDataSource.saveRole(session.role.name);
    await _localDataSource.saveNotificationAccountKey(
      session.staffId ?? _normalizePhone(phoneNumber),
    );
    DioClient.setAuthToken(session.token);

    final currentFcmToken = await FirebaseMessaging.instance.getToken() ?? '';
    if (currentFcmToken.isNotEmpty) {
      await _localDataSource.saveFcmToken(currentFcmToken);
    }

    return session;
  }

  @override
  Future<void> resendOtp(String phoneNumber) =>
      _remoteDataSource.resendOtp(phoneNumber);

  @override
  Future<void> logout() async {
    await _localDataSource.clearToken();
    await _localDataSource.clearRole();
    await _localDataSource.clearNotificationAccountKey();
    DioClient.clearAuthToken();
  }

  @override
  bool isLoggedIn() => _localDataSource.getToken() != null;

  String _normalizePhone(String phoneNumber) {
    var digits = phoneNumber.replaceAll(RegExp(r'[^0-9]'), '');
    if (digits.startsWith('00966')) return digits.substring(5);
    if (digits.startsWith('966')) return digits.substring(3);
    if (digits.startsWith('05')) return digits.substring(1);
    return digits;
  }
}
