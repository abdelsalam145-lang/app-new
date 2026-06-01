import 'package:asemaa_elkoon/core/network/dio_client.dart';
import 'package:asemaa_elkoon/core/services/app_locale_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/change_language_usecase.dart';
import '../../domain/usecases/get_saved_language_usecase.dart';
import 'language_state.dart';
import 'dart:ui' as ui;

class LanguageCubit extends Cubit<LanguageState> {
  final ChangeLanguageUseCase changeLanguageUseCase;
  final GetSavedLanguageUseCase getSavedLanguageUseCase;
  final Locale Function() _deviceLocaleReader;

  LanguageCubit({
    required this.changeLanguageUseCase,
    required this.getSavedLanguageUseCase,
    Locale Function()? deviceLocaleReader,
  }) : _deviceLocaleReader =
           deviceLocaleReader ?? (() => ui.PlatformDispatcher.instance.locale),
       super(const LanguageInitial(Locale('en')));

  Future<void> getSavedLanguage() async {
    final String? cachedLanguageCode = await getSavedLanguageUseCase.call();

    if (cachedLanguageCode != null) {
      AppLocaleProvider.set(cachedLanguageCode);
      DioClient.setLanguage(cachedLanguageCode);
      emit(LanguageChanged(Locale(cachedLanguageCode)));
    } else {
      // Fallback to device locale
      final deviceLocale = _deviceLocaleReader();
      final resolvedLanguageCode = deviceLocale.languageCode == 'ar'
          ? 'ar'
          : 'en';
      await changeLanguageUseCase.call(languageCode: resolvedLanguageCode);
      AppLocaleProvider.set(resolvedLanguageCode);
      DioClient.setLanguage(resolvedLanguageCode);
      emit(LanguageChanged(Locale(resolvedLanguageCode)));
    }
  }

  Future<void> changeLanguage(String languageCode) async {
    if (state.locale.languageCode == languageCode) return;

    await changeLanguageUseCase.call(languageCode: languageCode);
    AppLocaleProvider.set(languageCode);
    DioClient.setLanguage(languageCode);
    emit(LanguageChanged(Locale(languageCode)));
  }
}
