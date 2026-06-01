import 'package:asemaa_elkoon/features/auth/domain/entities/auth_session_entity.dart';
import 'package:asemaa_elkoon/features/auth/domain/repos/auth_repositery.dart';

class VerifyOtpUseCase {
  final AuthRepository repository;

  const VerifyOtpUseCase(this.repository);

  Future<AuthSessionEntity> call({
    required String phoneNumber,
    required String otpCode,
  }) => repository.verifyOtp(phoneNumber, otpCode);
}
