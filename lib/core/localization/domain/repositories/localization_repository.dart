abstract class LocalizationRepository {
  Future<bool> changeLanguage({required String languageCode});
  Future<String?> getSavedLanguage();
}
