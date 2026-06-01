import 'package:asemaa_elkoon/core/network/dio_client.dart';
import 'package:asemaa_elkoon/features/order_details/data/datasources/order_details_remote_data_source.dart';
import 'package:asemaa_elkoon/features/order_details/data/repositories/order_details_repository_impl.dart';
import 'package:asemaa_elkoon/features/order_details/domain/repositories/order_details_repository.dart';
import 'package:asemaa_elkoon/features/order_details/domain/usecases/cancel_order_usecase.dart';
import 'package:asemaa_elkoon/features/order_details/domain/usecases/get_order_details_usecase.dart';
import 'package:asemaa_elkoon/features/order_details/domain/usecases/submit_order_review_usecase.dart';
import 'package:asemaa_elkoon/features/order_details/presentation/cubit/order_details_cubit.dart';
import 'package:asemaa_elkoon/features/worker_app/data/datasources/technician_order_details_remote_data_source.dart';
import 'package:asemaa_elkoon/features/worker_app/data/datasources/technician_media_picker_local_data_source.dart';
import 'package:asemaa_elkoon/features/worker_app/data/datasources/technician_order_step_local_data_source.dart';
import 'package:asemaa_elkoon/features/worker_app/data/datasources/technician_order_status_remote_data_source.dart';
import 'package:asemaa_elkoon/features/worker_app/data/datasources/technician_orders_remote_data_source.dart';
import 'package:asemaa_elkoon/features/worker_app/data/datasources/technician_work_form_data_local_data_source.dart';
import 'package:asemaa_elkoon/features/worker_app/data/datasources/technician_work_form_step_local_data_source.dart';
import 'package:asemaa_elkoon/features/worker_app/data/repositories_impl/technician_media_picker_repository_impl.dart';
import 'package:asemaa_elkoon/features/worker_app/data/repositories_impl/technician_order_status_repository_impl.dart';
import 'package:asemaa_elkoon/features/worker_app/data/repositories_impl/technician_orders_repository_impl.dart';
import 'package:asemaa_elkoon/features/worker_app/data/repositories_impl/technician_work_form_draft_repository_impl.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/repositories/technician_media_picker_repository.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/repositories/technician_order_status_repository.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/repositories/technician_orders_repository.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/repositories/technician_work_form_draft_repository.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/usecases/get_technician_orders_usecase.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/usecases/pick_technician_media_usecase.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/usecases/update_technician_order_status_usecase.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/cubit/technician_order_action_cubit.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/cubit/technician_orders_cubit.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/controllers/technician_media_picker_controller.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/technician_flow_tags.dart';
import 'package:get_it/get_it.dart';

void initTechnicianApp(GetIt sl) {
  sl.registerLazySingleton<TechnicianOrderStepLocalDataSource>(
    () => TechnicianOrderStepLocalDataSourceImpl(
      prefs: sl(),
      authLocalDataSource: sl(),
    ),
  );
  sl.registerLazySingleton<TechnicianWorkFormStepLocalDataSource>(
    () => TechnicianWorkFormStepLocalDataSourceImpl(
      prefs: sl(),
      authLocalDataSource: sl(),
    ),
  );
  sl.registerLazySingleton<TechnicianWorkFormDataLocalDataSource>(
    () => TechnicianWorkFormDataLocalDataSourceImpl(authLocalDataSource: sl()),
  );
  sl.registerLazySingleton<TechnicianWorkFormDraftRepository>(
    () => TechnicianWorkFormDraftRepositoryImpl(localDataSource: sl()),
  );
  sl.registerLazySingleton<TechnicianMediaPickerLocalDataSource>(
    () => TechnicianMediaPickerLocalDataSourceImpl(),
  );
  sl.registerLazySingleton<TechnicianMediaPickerRepository>(
    () => TechnicianMediaPickerRepositoryImpl(localDataSource: sl()),
  );
  sl.registerLazySingleton(() => PickTechnicianMediaUseCase(sl()));
  sl.registerFactory(
    () => TechnicianMediaPickerController(pickMedia: sl()),
  );
  sl.registerLazySingleton<TechnicianOrdersRemoteDataSource>(
    () => TechnicianOrdersRemoteDataSourceImpl.withDependencies(
      dio: DioClient.instance,
      stepLocalDataSource: sl(),
    ),
    instanceName: technicianOrdersTag,
  );
  sl.registerLazySingleton<TechnicianOrdersRepository>(
    () => TechnicianOrdersRepositoryImpl(
      remote: sl(instanceName: technicianOrdersTag),
    ),
    instanceName: technicianOrdersTag,
  );
  sl.registerLazySingleton(
    () => GetTechnicianOrdersUseCase(sl(instanceName: technicianOrdersTag)),
    instanceName: technicianOrdersTag,
  );
  sl.registerFactory(
    () =>
        TechnicianOrdersCubit(getOrders: sl(instanceName: technicianOrdersTag)),
    instanceName: technicianOrdersTag,
  );

  sl.registerLazySingleton<OrderDetailsRemoteDataSource>(
    () => TechnicianOrderDetailsRemoteDataSourceImpl(
      dio: DioClient.instance,
      stepLocalDataSource: sl(),
    ),
    instanceName: technicianOrderDetailsTag,
  );
  sl.registerLazySingleton<OrderDetailsRepository>(
    () => OrderDetailsRepositoryImpl(
      remoteDataSource: sl(instanceName: technicianOrderDetailsTag),
    ),
    instanceName: technicianOrderDetailsTag,
  );
  sl.registerLazySingleton(
    () => GetOrderDetailsUseCase(sl(instanceName: technicianOrderDetailsTag)),
    instanceName: technicianOrderDetailsTag,
  );
  sl.registerLazySingleton(
    () => CancelOrderUseCase(sl(instanceName: technicianOrderDetailsTag)),
    instanceName: technicianOrderDetailsTag,
  );
  sl.registerLazySingleton(
    () => SubmitOrderReviewUseCase(sl(instanceName: technicianOrderDetailsTag)),
    instanceName: technicianOrderDetailsTag,
  );
  sl.registerLazySingleton<TechnicianOrderStatusRemoteDataSource>(
    () => TechnicianOrderStatusRemoteDataSourceImpl(),
  );
  sl.registerLazySingleton<TechnicianOrderStatusRepository>(
    () => TechnicianOrderStatusRepositoryImpl(remoteDataSource: sl()),
  );
  sl.registerLazySingleton(() => UpdateTechnicianOrderStatusUseCase(sl()));
  sl.registerFactory(
    () => OrderDetailsCubit(
      getOrderDetails: sl(instanceName: technicianOrderDetailsTag),
      cancelOrder: sl(instanceName: technicianOrderDetailsTag),
      submitOrderReview: sl(instanceName: technicianOrderDetailsTag),
    ),
    instanceName: technicianOrderDetailsTag,
  );
  sl.registerFactory(
    () => TechnicianOrderActionCubit(
      updateTaskStatus: sl(),
      stepLocalDataSource: sl(),
    ),
  );
}

@Deprecated('Use initTechnicianApp instead.')
void initWorkerApp(GetIt sl) => initTechnicianApp(sl);
