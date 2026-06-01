import 'package:asemaa_elkoon/core/constants/api_endpoints.dart';
import 'package:asemaa_elkoon/core/network/dio_client.dart';
import 'package:asemaa_elkoon/features/admin_app/data/datasources/admin_order_remote_data_source.dart';
import 'package:asemaa_elkoon/features/admin_app/data/repositories_impl/admin_order_repository_impl.dart';
import 'package:asemaa_elkoon/features/admin_app/domain/repositories/admin_order_repository.dart';
import 'package:asemaa_elkoon/features/admin_app/domain/usecases/accept_order_usecase.dart';
import 'package:asemaa_elkoon/features/admin_app/domain/usecases/assign_worker_usecase.dart';
import 'package:asemaa_elkoon/features/admin_app/domain/usecases/get_available_workers_usecase.dart';
import 'package:asemaa_elkoon/features/admin_app/domain/usecases/get_order_queue_usecase.dart';
import 'package:asemaa_elkoon/features/admin_app/domain/usecases/reject_order_usecase.dart';
import 'package:asemaa_elkoon/features/admin_app/presentation/cubit/admin_order_cubit.dart';
import 'package:asemaa_elkoon/features/manager_orders/data/datasources/manager_orders_remote_data_source.dart';
import 'package:asemaa_elkoon/features/manager_orders/data/repositories/manager_orders_repository_impl.dart';
import 'package:asemaa_elkoon/features/manager_orders/domain/repositories/manager_orders_repository.dart';
import 'package:asemaa_elkoon/features/manager_orders/domain/usecases/get_manager_active_orders_usecase.dart';
import 'package:asemaa_elkoon/features/manager_orders/domain/usecases/get_manager_orders_usecase.dart';
import 'package:asemaa_elkoon/features/manager_orders/presentation/cubit/assign_technician_cubit.dart';
import 'package:asemaa_elkoon/features/manager_orders/presentation/cubit/manager_orders_cubit.dart';
import 'package:asemaa_elkoon/features/order_details/data/datasources/order_details_remote_data_source.dart';
import 'package:asemaa_elkoon/features/order_details/data/repositories/order_details_repository_impl.dart';
import 'package:asemaa_elkoon/features/order_details/domain/repositories/order_details_repository.dart';
import 'package:asemaa_elkoon/features/order_details/domain/usecases/cancel_order_usecase.dart';
import 'package:asemaa_elkoon/features/order_details/domain/usecases/get_order_details_usecase.dart';
import 'package:asemaa_elkoon/features/order_details/domain/usecases/submit_order_review_usecase.dart';
import 'package:asemaa_elkoon/features/order_details/presentation/cubit/order_details_cubit.dart';
import 'package:get_it/get_it.dart';

void initManagerApp(GetIt sl) {
  sl.registerLazySingleton<AdminOrderRemoteDataSource>(
    () => AdminOrderRemoteDataSourceImpl(),
  );
  sl.registerLazySingleton<AdminOrderRepository>(
    () => AdminOrderRepositoryImpl(remoteDataSource: sl()),
  );
  sl.registerLazySingleton(() => GetOrderQueueUseCase(sl()));
  sl.registerLazySingleton(() => AssignWorkerUseCase(sl()));
  sl.registerLazySingleton(() => GetAvailableWorkersUseCase(sl()));
  sl.registerLazySingleton(() => AcceptOrderUseCase(sl()));
  sl.registerLazySingleton(() => RejectOrderUseCase(sl()));
  sl.registerFactory(
    () => AdminOrderCubit(
      getOrderQueue: sl(),
      assignWorker: sl(),
      getAvailableWorkers: sl(),
      acceptOrder: sl(),
      rejectOrder: sl(),
    ),
  );
  sl.registerFactory(
    () => AssignTechnicianCubit(getWorkers: sl(), assignWorker: sl()),
  );

  // Manager orders
  sl.registerLazySingleton<ManagerOrdersRemoteDataSource>(
    () => ManagerOrdersRemoteDataSourceImpl(),
  );
  sl.registerLazySingleton<ManagerOrdersRepository>(
    () => ManagerOrdersRepositoryImpl(remote: sl()),
  );
  sl.registerLazySingleton(() => GetManagerOrdersUseCase(sl()));
  sl.registerLazySingleton(() => GetManagerActiveOrdersUseCase(sl()));
  sl.registerFactory(
    () => ManagerOrdersCubit(getOrders: sl(), getActiveOrders: sl()),
  );

  // Shared order details for manager/admin flows.
  if (!sl.isRegistered<OrderDetailsRemoteDataSource>()) {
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
  }

  final managerOrderDetailsUrlFactory = ApiEndpoints.managerOrderById;

  const tag = 'managerOrderDetails';
  sl.registerLazySingleton<OrderDetailsRemoteDataSource>(
    () => OrderDetailsRemoteDataSourceImpl(
      dio: DioClient.instance,
      urlFactory: managerOrderDetailsUrlFactory,
      errorLogName: 'ManagerOrderDetailsRemoteDataSource',
      usePost: false,
    ),
    instanceName: tag,
  );
  sl.registerLazySingleton<OrderDetailsRepository>(
    () => OrderDetailsRepositoryImpl(remoteDataSource: sl(instanceName: tag)),
    instanceName: tag,
  );
  sl.registerLazySingleton(
    () => GetOrderDetailsUseCase(sl(instanceName: tag)),
    instanceName: tag,
  );
  sl.registerLazySingleton(
    () => CancelOrderUseCase(sl(instanceName: tag)),
    instanceName: tag,
  );
  sl.registerLazySingleton(
    () => SubmitOrderReviewUseCase(sl(instanceName: tag)),
    instanceName: tag,
  );
  sl.registerFactory(
    () => OrderDetailsCubit(
      getOrderDetails: sl(instanceName: tag),
      cancelOrder: sl(instanceName: tag),
      submitOrderReview: sl(instanceName: tag),
    ),
    instanceName: tag,
  );
}

@Deprecated('Use initManagerApp instead.')
void initAdminApp(GetIt sl) => initManagerApp(sl);
