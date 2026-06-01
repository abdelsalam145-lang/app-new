import 'package:asemaa_elkoon/features/splash/data/datasources/splash_local_data_source_impl.dart';
import 'package:asemaa_elkoon/features/splash/domain/datasources/splash_local_data_source.dart';
import 'package:asemaa_elkoon/features/splash/domain/usecases/resolve_auth_status_usecase.dart';
import 'package:asemaa_elkoon/features/splash/presentation/cubit/splash_cubit.dart';
import 'package:get_it/get_it.dart';

/// Registers all splash-feature dependencies into [sl].
///
/// Must be called after [initShared], which registers [SessionGuard],
/// [AuthLocalDataSource], [SharedPreferences], and [AppConfig].
void initSplash(GetIt sl) {
  sl.registerLazySingleton<SplashLocalDataSource>(
    () => SplashLocalDataSourceImpl(
      sessionGuard: sl(),
      authLocalDataSource: sl(),
      prefs: sl(),
      config: sl(),
    ),
  );

  sl.registerLazySingleton<ResolveAuthStatusUseCase>(
    () => ResolveAuthStatusUseCase(sl()),
  );

  // Factory so each cold start gets a fresh cubit instance.
  sl.registerFactory<SplashCubit>(() => SplashCubit(sl()));
}
