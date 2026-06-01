import 'package:asemaa_elkoon/features/notifications/data/datasources/notification_fcm_handler.dart';
import 'package:asemaa_elkoon/features/notifications/data/datasources/notification_local_data_source.dart';
import 'package:asemaa_elkoon/features/notifications/data/datasources/notification_remote_data_source.dart';
import 'package:asemaa_elkoon/features/notifications/data/repositories/notification_repository_impl.dart';
import 'package:asemaa_elkoon/features/notifications/domain/repositories/notification_repository.dart';
import 'package:asemaa_elkoon/features/notifications/domain/usecases/add_notification_usecase.dart';
import 'package:asemaa_elkoon/features/notifications/domain/usecases/get_notifications_usecase.dart';
import 'package:asemaa_elkoon/features/notifications/domain/usecases/get_unread_count_usecase.dart';
import 'package:asemaa_elkoon/features/notifications/domain/usecases/mark_all_as_read_usecase.dart';
import 'package:asemaa_elkoon/features/notifications/domain/usecases/mark_as_read_usecase.dart';
import 'package:asemaa_elkoon/features/notifications/domain/usecases/refresh_notifications_usecase.dart';
import 'package:asemaa_elkoon/features/notifications/presentation/cubit/notification_cubit.dart';
import 'package:get_it/get_it.dart';

void initNotifications(GetIt sl) {
  // Data sources — singletons so all layers share the same in-memory store
  sl.registerLazySingleton<NotificationLocalDataSource>(
    () =>
        NotificationLocalDataSourceImpl(prefs: sl(), authLocalDataSource: sl()),
  );
  sl.registerLazySingleton<NotificationRemoteDataSource>(
    () => NotificationRemoteDataSourceImpl(),
  );
  sl.registerLazySingleton<NotificationFcmHandler>(
    () => NotificationFcmHandler(sl(), sl()),
  );

  // Repository — receives the FCM handler so it can expose the tap stream.
  sl.registerLazySingleton<NotificationRepository>(
    () => NotificationRepositoryImpl(sl(), sl(), sl()),
  );

  // Use cases
  sl.registerLazySingleton(() => GetNotificationsUseCase(sl()));
  sl.registerLazySingleton(() => GetUnreadCountUseCase(sl()));
  sl.registerLazySingleton(() => MarkAsReadUseCase(sl()));
  sl.registerLazySingleton(() => MarkAllAsReadUseCase(sl()));
  sl.registerLazySingleton(() => RefreshNotificationsUseCase(sl()));
  sl.registerLazySingleton(() => AddNotificationUseCase(sl()));

  // Cubit — factory so each BlocProvider.create gets a fresh instance
  sl.registerLazySingleton(
    () => NotificationCubit(
      getNotifications: sl(),
      markAsRead: sl(),
      markAllAsRead: sl(),
      refreshNotifications: sl(),
      repository: sl(),
    ),
  );
}
