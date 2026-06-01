import 'package:asemaa_elkoon/features/auth/domain/repos/auth_repositery.dart';

class IsLoggedInUseCase {
  final AuthRepository _repository;
  IsLoggedInUseCase(this._repository);
  bool call() => _repository.isLoggedIn();
}
