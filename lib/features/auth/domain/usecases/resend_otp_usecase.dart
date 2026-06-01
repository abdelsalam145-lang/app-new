import 'package:asemaa_elkoon/features/auth/domain/repos/auth_repositery.dart';

class ResendOtpUseCase {
  final AuthRepository repository;

  const ResendOtpUseCase(this.repository);

  Future<void> call({required String phoneNumber}) =>
      repository.resendOtp(phoneNumber);
}
