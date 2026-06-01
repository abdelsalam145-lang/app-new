import 'package:asemaa_elkoon/features/notifications/domain/repositories/notification_repository.dart';

class RefreshNotificationsUseCase {
  final NotificationRepository _repo;

  RefreshNotificationsUseCase(this._repo);

  Future<void> call() => _repo.refreshNotifications();
}
