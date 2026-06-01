import 'package:asemaa_elkoon/features/auth/domain/repos/auth_repositery.dart';

class LoginUseCase {
  final AuthRepository repository;

  const LoginUseCase(this.repository);

  Future<void> call({required String phoneNumber}) =>
      repository.sendOtp(phoneNumber);
}
