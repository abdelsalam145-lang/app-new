import '../../domain/repositories/localization_repository.dart';
import '../datasources/localization_local_data_source.dart';

class LocalizationRepositoryImpl implements LocalizationRepository {
  final LocalizationLocalDataSource localDataSource;

  LocalizationRepositoryImpl({required this.localDataSource});

  @override
  Future<bool> changeLanguage({required String languageCode}) async {
    return await localDataSource.cacheLanguageCode(languageCode);
  }

  @override
  Future<String?> getSavedLanguage() async {
    return await localDataSource.getCachedLanguageCode();
  }
}
