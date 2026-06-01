import 'package:asemaa_elkoon/core/network/dio_client.dart';
import 'package:asemaa_elkoon/features/home/data/datasources/home_remote_data_source.dart';
import 'package:asemaa_elkoon/features/home/data/repositories/home_repository_impl.dart';
import 'package:asemaa_elkoon/features/home/domain/repositories/home_repository.dart';
import 'package:asemaa_elkoon/features/home/domain/usecases/get_home_data_usecase.dart';
import 'package:asemaa_elkoon/features/home/presentation/cubit/home_cubit.dart';
import 'package:asemaa_elkoon/features/order_details/data/datasources/order_details_remote_data_source.dart';
import 'package:asemaa_elkoon/features/order_details/data/repositories/order_details_repository_impl.dart';
import 'package:asemaa_elkoon/features/order_details/domain/repositories/order_details_repository.dart';
import 'package:asemaa_elkoon/features/order_details/domain/usecases/cancel_order_usecase.dart';
import 'package:asemaa_elkoon/features/order_details/domain/usecases/get_order_details_usecase.dart';
import 'package:asemaa_elkoon/features/order_details/domain/usecases/submit_order_review_usecase.dart';
import 'package:asemaa_elkoon/features/order_details/presentation/cubit/order_details_cubit.dart';
import 'package:asemaa_elkoon/features/onboarding/data/datasources/onboarding_local_data_source.dart';
import 'package:asemaa_elkoon/features/onboarding/data/repositories/onboarding_repository_impl.dart';
import 'package:asemaa_elkoon/features/onboarding/domain/repositories/onboarding_repository.dart';
import 'package:asemaa_elkoon/features/onboarding/domain/usecases/check_onboarding_seen_usecase.dart';
import 'package:asemaa_elkoon/features/onboarding/domain/usecases/complete_onboarding_usecase.dart';
import 'package:asemaa_elkoon/features/onboarding/presentation/cubit/onboarding_cubit.dart';
import 'package:asemaa_elkoon/features/profile/data/datasources/profile_remote_data_source.dart';
import 'package:asemaa_elkoon/features/profile/data/repositories/profile_repository_impl.dart';
import 'package:asemaa_elkoon/features/profile/domain/repositories/profile_repository.dart';
import 'package:asemaa_elkoon/features/profile/domain/usecases/change_phone_usecase.dart';
import 'package:asemaa_elkoon/features/profile/domain/usecases/confirm_change_phone_usecase.dart';
import 'package:asemaa_elkoon/features/profile/domain/usecases/delete_profile_usecase.dart';
import 'package:asemaa_elkoon/features/profile/domain/usecases/get_profile_usecase.dart';
import 'package:asemaa_elkoon/features/profile/domain/usecases/update_profile_usecase.dart';
import 'package:asemaa_elkoon/features/profile/presentation/cubit/change_phone_cubit.dart';
import 'package:asemaa_elkoon/features/profile/presentation/cubit/profile_cubit.dart';
import 'package:asemaa_elkoon/features/service_request/data/datasources/service_request_remote_data_source.dart';
import 'package:asemaa_elkoon/features/service_request/data/repositories/service_request_repository_impl.dart';
import 'package:asemaa_elkoon/features/service_request/domain/repositories/service_request_repository.dart';
import 'package:asemaa_elkoon/features/service_request/domain/usecases/create_elevator_usecase.dart';
import 'package:asemaa_elkoon/features/service_request/domain/usecases/get_user_elevators_usecase.dart';
import 'package:asemaa_elkoon/features/service_request/domain/usecases/submit_service_request_usecase.dart';
import 'package:asemaa_elkoon/features/service_request/domain/usecases/update_elevator_usecase.dart';
import 'package:asemaa_elkoon/features/service_request/presentation/cubit/service_request_cubit.dart';
import 'package:get_it/get_it.dart';

void initUserApp(GetIt sl) {
  // ── Onboarding ──────────────────────────────────────────────────────────────
  sl.registerLazySingleton<OnboardingLocalDataSource>(
    () => OnboardingLocalDataSourceImpl(sharedPreferences: sl()),
  );
  sl.registerLazySingleton<OnboardingRepository>(
    () => OnboardingRepositoryImpl(localDataSource: sl()),
  );
  sl.registerLazySingleton(() => CheckOnboardingSeenUseCase(sl()));
  sl.registerLazySingleton(() => CompleteOnboardingUseCase(sl()));
  sl.registerFactory(() => OnboardingCubit(completeOnboardingUseCase: sl()));

  // ── Home ────────────────────────────────────────────────────────────────────
  sl.registerLazySingleton<HomeRemoteDataSource>(
    () => HomeRemoteDataSourceImpl(),
  );
  sl.registerLazySingleton<HomeRepository>(
    () => HomeRepositoryImpl(remoteDataSource: sl()),
  );
  sl.registerLazySingleton(() => GetHomeDataUseCase(sl()));
  sl.registerFactory(() => HomeCubit(getHomeData: sl(), getProfile: sl()));

  // ── Profile ─────────────────────────────────────────────────────────────────
  sl.registerLazySingleton<OrderDetailsRemoteDataSource>(
    () => OrderDetailsRemoteDataSourceImpl(dio: DioClient.instance),
  );
  sl.registerLazySingleton<OrderDetailsRepository>(
    () => OrderDetailsRepositoryImpl(remoteDataSource: sl()),
  );
  sl.registerLazySingleton(() => GetOrderDetailsUseCase(sl()));
  sl.registerLazySingleton(() => CancelOrderUseCase(sl()));
  sl.registerLazySingleton(() => SubmitOrderReviewUseCase(sl()));
  sl.registerFactory(
    () => OrderDetailsCubit(
      getOrderDetails: sl(),
      cancelOrder: sl(),
      submitOrderReview: sl(),
    ),
  );

  sl.registerLazySingleton<ProfileRemoteDataSource>(
    () => ProfileRemoteDataSourceImpl(dio: DioClient.instance),
  );
  sl.registerLazySingleton<ProfileRepository>(
    () => ProfileRepositoryImpl(remoteDataSource: sl()),
  );
  sl.registerLazySingleton(() => GetProfileUseCase(sl()));
  sl.registerLazySingleton(() => UpdateProfileUseCase(sl()));
  sl.registerLazySingleton(() => DeleteProfileUseCase(sl()));
  sl.registerLazySingleton(() => ChangePhoneUseCase(sl()));
  sl.registerLazySingleton(() => ConfirmChangePhoneUseCase(sl()));
  sl.registerFactory(
    () => ProfileCubit(
      getProfile: sl(),
      updateProfile: sl(),
      deleteProfile: sl(),
    ),
  );
  sl.registerFactory(
    () => ChangePhoneCubit(changePhone: sl(), confirmChangePhone: sl()),
  );

  // ── Service Request ─────────────────────────────────────────────────────────
  sl.registerLazySingleton<ServiceRequestRemoteDataSource>(
    () => ServiceRequestRemoteDataSourceImpl(),
  );
  sl.registerLazySingleton<ServiceRequestRepository>(
    () => ServiceRequestRepositoryImpl(remoteDataSource: sl()),
  );
  sl.registerLazySingleton(() => GetUserElevatorsUseCase(sl()));
  sl.registerLazySingleton(() => CreateElevatorUseCase(sl()));
  sl.registerLazySingleton(() => UpdateElevatorUseCase(sl()));
  sl.registerLazySingleton(() => SubmitServiceRequestUseCase(sl()));
  sl.registerFactory(
    () => ServiceRequestCubit(
      getUserElevators: sl(),
      createElevator: sl(),
      updateElevator: sl(),
      submitRequest: sl(),
    ),
  );
}
