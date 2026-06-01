import 'package:asemaa_elkoon/features/notifications/domain/repositories/notification_repository.dart';

class MarkAllAsReadUseCase {
  final NotificationRepository _repo;
  MarkAllAsReadUseCase(this._repo);

  void call() => _repo.markAllAsRead();
}
