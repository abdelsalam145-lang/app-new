import '../repositories/localization_repository.dart';

class ChangeLanguageUseCase {
  final LocalizationRepository repository;

  ChangeLanguageUseCase(this.repository);

  Future<bool> call({required String languageCode}) async {
    return await repository.changeLanguage(languageCode: languageCode);
  }
}
