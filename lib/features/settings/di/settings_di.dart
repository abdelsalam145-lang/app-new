import 'package:asemaa_elkoon/features/settings/data/datasources/settings_remote_data_source.dart';
import 'package:asemaa_elkoon/features/settings/data/repositories/settings_repository_impl.dart';
import 'package:asemaa_elkoon/features/settings/domain/repositories/settings_repository.dart';
import 'package:asemaa_elkoon/features/settings/domain/usecases/get_policy_usecase.dart';
import 'package:asemaa_elkoon/features/settings/domain/usecases/get_support_usecase.dart';
import 'package:asemaa_elkoon/features/settings/domain/usecases/get_terms_usecase.dart';
import 'package:asemaa_elkoon/features/settings/domain/usecases/toggle_notification_usecase.dart';
import 'package:asemaa_elkoon/features/settings/presentation/cubit/settings_content_cubit.dart';
import 'package:asemaa_elkoon/features/settings/presentation/cubit/settings_cubit.dart';
import 'package:asemaa_elkoon/features/settings/presentation/cubit/support_cubit.dart';
import 'package:asemaa_elkoon/core/network/dio_client.dart';
import 'package:get_it/get_it.dart';

void initSettings(GetIt sl) {
  sl.registerLazySingleton<SettingsRemoteDataSource>(
    () => SettingsRemoteDataSourceImpl(DioClient.instance),
  );
  sl.registerLazySingleton<SettingsRepository>(
    () => SettingsRepositoryImpl(remote: sl(), prefs: sl()),
  );
  sl.registerLazySingleton(() => ToggleNotificationUseCase(sl()));
  sl.registerLazySingleton(() => GetTermsUseCase(sl()));
  sl.registerLazySingleton(() => GetPolicyUseCase(sl()));
  sl.registerLazySingleton(() => GetSupportUseCase(sl()));
  sl.registerFactory(
    () => SettingsCubit(repository: sl(), toggleNotification: sl()),
  );
  sl.registerFactory(
    () => SettingsContentCubit(getTerms: sl(), getPolicy: sl()),
  );
  sl.registerFactory(() => SupportCubit(getSupport: sl()));
}
