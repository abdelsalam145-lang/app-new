import 'package:asemaa_elkoon/features/notifications/domain/entities/notification_entity.dart';
import 'package:asemaa_elkoon/features/notifications/domain/repositories/notification_repository.dart';

class AddNotificationUseCase {
  final NotificationRepository _repo;
  AddNotificationUseCase(this._repo);

  void call(NotificationEntity notification) =>
      _repo.addNotification(notification);
}
