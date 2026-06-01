import 'package:asemaa_elkoon/core/localization/domain/repositories/localization_repository.dart';
import 'package:asemaa_elkoon/core/localization/domain/usecases/change_language_usecase.dart';
import 'package:asemaa_elkoon/core/localization/domain/usecases/get_saved_language_usecase.dart';
import 'package:asemaa_elkoon/core/localization/presentation/cubit/language_cubit.dart';
import 'package:asemaa_elkoon/core/network/dio_client.dart';
import 'package:asemaa_elkoon/core/services/app_locale_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('LanguageCubit', () {
    test(
      'persists the device locale fallback when no saved language exists',
      () async {
        final repository = _FakeLocalizationRepository();
        final cubit = LanguageCubit(
          changeLanguageUseCase: ChangeLanguageUseCase(repository),
          getSavedLanguageUseCase: GetSavedLanguageUseCase(repository),
          deviceLocaleReader: () => const Locale('en'),
        );
        addTearDown(cubit.close);

        await cubit.getSavedLanguage();

        expect(repository.lastSavedLanguageCode, 'en');
        expect(cubit.state.locale.languageCode, 'en');
        expect(AppLocaleProvider.code, 'en');
        expect(DioClient.currentLanguageCode, 'en');
      },
    );

    test('uses the cached language without rewriting it', () async {
      final repository = _FakeLocalizationRepository(cachedLanguageCode: 'ar');
      final cubit = LanguageCubit(
        changeLanguageUseCase: ChangeLanguageUseCase(repository),
        getSavedLanguageUseCase: GetSavedLanguageUseCase(repository),
        deviceLocaleReader: () => const Locale('en'),
      );
      addTearDown(cubit.close);

      await cubit.getSavedLanguage();

      expect(repository.lastSavedLanguageCode, isNull);
      expect(cubit.state.locale.languageCode, 'ar');
      expect(AppLocaleProvider.code, 'ar');
      expect(DioClient.currentLanguageCode, 'ar');
    });
  });
}

class _FakeLocalizationRepository implements LocalizationRepository {
  String? cachedLanguageCode;
  String? lastSavedLanguageCode;

  _FakeLocalizationRepository({this.cachedLanguageCode});

  @override
  Future<bool> changeLanguage({required String languageCode}) async {
    lastSavedLanguageCode = languageCode;
    cachedLanguageCode = languageCode;
    return true;
  }

  @override
  Future<String?> getSavedLanguage() async => cachedLanguageCode;
}
