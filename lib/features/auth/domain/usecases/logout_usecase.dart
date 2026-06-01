import 'package:asemaa_elkoon/features/auth/domain/repos/auth_repositery.dart';

class LogoutUseCase {
  final AuthRepository _repository;
  LogoutUseCase(this._repository);
  Future<void> call() => _repository.logout();
}
