import 'package:asemaa_elkoon/features/auth/domain/entities/auth_session_entity.dart';
import 'package:asemaa_elkoon/features/auth/domain/entities/user_entity.dart';

abstract class AuthRepository {
  Future<UserEntity> register(UserEntity params);
  Future<void> sendOtp(String phoneNumber);
  Future<AuthSessionEntity> verifyOtp(String phoneNumber, String otpCode);
  Future<void> resendOtp(String phoneNumber);
  Future<void> logout();
  bool isLoggedIn();
}
