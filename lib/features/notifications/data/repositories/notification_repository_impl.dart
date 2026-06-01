import 'package:asemaa_elkoon/features/notifications/data/datasources/notification_fcm_handler.dart';
import 'package:asemaa_elkoon/features/notifications/data/datasources/notification_local_data_source.dart';
import 'package:asemaa_elkoon/features/notifications/data/datasources/notification_remote_data_source.dart';
import 'package:asemaa_elkoon/features/notifications/data/models/notification_model.dart';
import 'package:asemaa_elkoon/features/notifications/domain/entities/notification_entity.dart';
import 'package:asemaa_elkoon/features/notifications/domain/repositories/notification_repository.dart';

class NotificationRepositoryImpl implements NotificationRepository {
  final NotificationLocalDataSource _localDataSource;
  final NotificationRemoteDataSource _remoteDataSource;
  final NotificationFcmHandler _fcmHandler;

  NotificationRepositoryImpl(
    this._localDataSource,
    this._remoteDataSource,
    this._fcmHandler,
  );

  @override
  List<NotificationEntity> getNotifications() => _localDataSource.getAll();

  @override
  int getUnreadCount() => _localDataSource.getUnreadCount();

  @override
  Stream<List<NotificationEntity>> get notificationsStream =>
      _localDataSource.stream;

  @override
  Stream<Map<String, dynamic>> get tapPayloads => _fcmHandler.tapPayloads;

  @override
  Map<String, dynamic>? consumeInitialTapPayload() =>
      _fcmHandler.consumeInitialTapPayload();

  @override
  Future<void> reloadLocalNotifications() =>
      _localDataSource.reloadFromStorage();

  @override
  Future<void> refreshNotifications() async {
    final notifications = await _remoteDataSource.getNotifications();
    _localDataSource.syncFromRemote(notifications);
  }

  @override
  void addNotification(NotificationEntity notification) =>
      _localDataSource.add(NotificationModel.fromEntity(notification));

  @override
  void markAsRead(String id) => _localDataSource.markAsRead(id);

  @override
  void markAllAsRead() => _localDataSource.markAllAsRead();
}
