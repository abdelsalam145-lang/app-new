import 'package:asemaa_elkoon/features/profile/domain/repositories/profile_repository.dart';

class ConfirmChangePhoneUseCase {
  final ProfileRepository _repository;

  ConfirmChangePhoneUseCase(this._repository);

  Future<void> call(String changedPhone, String code) =>
      _repository.confirmChangePhone(changedPhone, code);
}
