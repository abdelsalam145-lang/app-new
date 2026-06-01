import 'package:asemaa_elkoon/features/notifications/domain/repositories/notification_repository.dart';

class MarkAsReadUseCase {
  final NotificationRepository _repo;
  MarkAsReadUseCase(this._repo);

  void call(String id) => _repo.markAsRead(id);
}
