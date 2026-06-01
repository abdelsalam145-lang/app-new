import 'package:asemaa_elkoon/features/settings/domain/repositories/settings_repository.dart';

class GetPolicyUseCase {
  final SettingsRepository _repository;
  const GetPolicyUseCase(this._repository);

  Future<String> call() => _repository.getPolicy();
}
