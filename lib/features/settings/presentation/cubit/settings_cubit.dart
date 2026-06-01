import 'package:asemaa_elkoon/core/error/app_exception.dart';
import 'package:asemaa_elkoon/features/settings/domain/usecases/toggle_notification_usecase.dart';
import 'package:asemaa_elkoon/features/settings/domain/repositories/settings_repository.dart';
import 'package:asemaa_elkoon/features/settings/presentation/cubit/settings_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SettingsCubit extends Cubit<SettingsState> {
  final ToggleNotificationUseCase _toggleNotification;

  SettingsCubit({
    required SettingsRepository repository,
    required ToggleNotificationUseCase toggleNotification,
  }) : _toggleNotification = toggleNotification,
       super(
         SettingsState(
           notificationsEnabled: repository.getNotificationsEnabled(),
         ),
       );

  Future<void> toggleNotifications(bool enabled) async {
    if (state.isTogglingNotifications) return;
    emit(
      state.copyWith(
        notificationsEnabled: enabled,
        isTogglingNotifications: true,
      ),
    );
    try {
      await _toggleNotification(enabled);
      emit(state.copyWith(isTogglingNotifications: false));
    } on AppException catch (e) {
      emit(
        state.copyWith(
          notificationsEnabled: !enabled,
          isTogglingNotifications: false,
          toggleError: e.message,
        ),
      );
    }
  }
}
