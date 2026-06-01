import 'package:asemaa_elkoon/features/settings/domain/repositories/settings_repository.dart';

class GetTermsUseCase {
  final SettingsRepository _repository;
  const GetTermsUseCase(this._repository);

  Future<String> call() => _repository.getTerms();
}
