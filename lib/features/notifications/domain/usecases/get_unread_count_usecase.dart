import 'package:asemaa_elkoon/features/notifications/domain/repositories/notification_repository.dart';

class GetUnreadCountUseCase {
  final NotificationRepository _repo;
  GetUnreadCountUseCase(this._repo);

  int call() => _repo.getUnreadCount();
}
