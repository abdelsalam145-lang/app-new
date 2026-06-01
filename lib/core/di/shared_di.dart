import 'dart:ui' as ui;

import 'package:asemaa_elkoon/core/localization/data/datasources/localization_local_data_source.dart';
import 'package:asemaa_elkoon/core/localization/data/repositories/localization_repository_impl.dart';
import 'package:asemaa_elkoon/core/localization/domain/repositories/localization_repository.dart';
import 'package:asemaa_elkoon/core/localization/domain/usecases/change_language_usecase.dart';
import 'package:asemaa_elkoon/core/localization/domain/usecases/get_saved_language_usecase.dart';
import 'package:asemaa_elkoon/core/localization/presentation/cubit/language_cubit.dart';
import 'package:asemaa_elkoon/core/network/dio_client.dart';
import 'package:asemaa_elkoon/core/services/device_metadata_service.dart';
import 'package:asemaa_elkoon/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:asemaa_elkoon/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:asemaa_elkoon/features/auth/data/repositories_Impl/auth_repository_impl.dart';
import 'package:asemaa_elkoon/features/auth/domain/repos/auth_repositery.dart';
import 'package:asemaa_elkoon/features/auth/domain/usecases/is_logged_in_usecase.dart';
import 'package:asemaa_elkoon/features/auth/domain/usecases/login_usecase.dart';
import 'package:asemaa_elkoon/features/auth/domain/usecases/logout_usecase.dart';
import 'package:asemaa_elkoon/features/auth/domain/usecases/register_usecase.dart';
import 'package:asemaa_elkoon/features/auth/domain/usecases/resend_otp_usecase.dart';
import 'package:asemaa_elkoon/features/auth/domain/usecases/verify_otp_usecase.dart';
import 'package:asemaa_elkoon/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:asemaa_elkoon/features/shared/auth/session_guard.dart';
import 'package:asemaa_elkoon/features/shared/config/app_config.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> initShared(GetIt sl, AppConfig config) async {
  // AppConfig — single source of truth for this flavor
  sl.registerLazySingleton<AppConfig>(() => config);

  // External
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => sharedPreferences);

  // Restore token so authenticated requests work after cold start
  final localAuth = AuthLocalDataSourceImpl(prefs: sharedPreferences);
  final savedToken = localAuth.getToken();
  if (savedToken != null) DioClient.setAuthToken(savedToken);

  // Restore language header
  final savedLanguage = sharedPreferences.getString(cachedLanguageCodeKey);
  final deviceLanguage = ui.PlatformDispatcher.instance.locale.languageCode;
  DioClient.setLanguage(savedLanguage ?? deviceLanguage);

  sl.registerLazySingleton<DeviceMetadataService>(
    () => DeviceMetadataServiceImpl(),
  );

  // Auth — data sources
  sl.registerLazySingleton<AuthLocalDataSource>(
    () => AuthLocalDataSourceImpl(prefs: sl()),
  );
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(deviceMetadataService: sl()),
  );

  // Auth — repository
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      remoteDataSource: sl(),
      localDataSource: sl(),
      config: sl(),
    ),
  );

  // Auth — use cases
  sl.registerLazySingleton(() => LoginUseCase(sl()));
  sl.registerLazySingleton(() => VerifyOtpUseCase(sl()));
  sl.registerLazySingleton(() => ResendOtpUseCase(sl()));
  sl.registerLazySingleton(() => RegisterUseCase(sl()));
  sl.registerLazySingleton(() => LogoutUseCase(sl()));
  sl.registerLazySingleton(() => IsLoggedInUseCase(sl()));

  // Auth — cubit
  sl.registerFactory(
    () => AuthCubit(
      loginUseCase: sl(),
      verifyOtpUseCase: sl(),
      resendOtpUseCase: sl(),
      registerUseCase: sl(),
      logoutUseCase: sl(),
    ),
  );

  // Session guard
  sl.registerLazySingleton(
    () => SessionGuard(localDataSource: sl(), config: sl()),
  );

  // Localization — data sources
  sl.registerLazySingleton<LocalizationLocalDataSource>(
    () => LocalizationLocalDataSourceImpl(sharedPreferences: sl()),
  );

  // Localization — repository
  sl.registerLazySingleton<LocalizationRepository>(
    () => LocalizationRepositoryImpl(localDataSource: sl()),
  );

  // Localization — use cases + cubit
  sl.registerLazySingleton(() => ChangeLanguageUseCase(sl()));
  sl.registerLazySingleton(() => GetSavedLanguageUseCase(sl()));
  sl.registerFactory(
    () => LanguageCubit(
      changeLanguageUseCase: sl(),
      getSavedLanguageUseCase: sl(),
    ),
  );
}
