import 'package:asemaa_elkoon/features/profile/domain/repositories/profile_repository.dart';

class ChangePhoneUseCase {
  final ProfileRepository _repository;

  ChangePhoneUseCase(this._repository);

  Future<void> call(String changedPhone) =>
      _repository.changePhone(changedPhone);
}
