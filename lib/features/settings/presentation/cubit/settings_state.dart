import 'package:equatable/equatable.dart';

class SettingsState extends Equatable {
  final bool notificationsEnabled;
  final bool isTogglingNotifications;
  final String? toggleError;

  const SettingsState({
    required this.notificationsEnabled,
    this.isTogglingNotifications = false,
    this.toggleError,
  });

  SettingsState copyWith({
    bool? notificationsEnabled,
    bool? isTogglingNotifications,
    String? toggleError,
  }) {
    return SettingsState(
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      isTogglingNotifications:
          isTogglingNotifications ?? this.isTogglingNotifications,
      toggleError: toggleError,
    );
  }

  @override
  List<Object?> get props => [
    notificationsEnabled,
    isTogglingNotifications,
    toggleError,
  ];
}
