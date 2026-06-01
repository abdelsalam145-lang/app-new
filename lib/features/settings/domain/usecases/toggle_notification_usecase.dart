import 'package:asemaa_elkoon/features/settings/domain/repositories/settings_repository.dart';

class ToggleNotificationUseCase {
  final SettingsRepository _repository;
  const ToggleNotificationUseCase(this._repository);

  Future<void> call(bool enabled) => _repository.toggleNotifications(enabled);
}
