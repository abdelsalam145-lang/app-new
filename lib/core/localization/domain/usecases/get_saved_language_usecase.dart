import '../repositories/localization_repository.dart';

class GetSavedLanguageUseCase {
  final LocalizationRepository repository;

  GetSavedLanguageUseCase(this.repository);

  Future<String?> call() async {
    return await repository.getSavedLanguage();
  }
}
