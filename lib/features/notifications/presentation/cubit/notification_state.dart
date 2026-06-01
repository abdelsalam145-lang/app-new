import 'package:asemaa_elkoon/features/notifications/domain/entities/notification_entity.dart';
import 'package:equatable/equatable.dart';

class NotificationState extends Equatable {
  final List<NotificationEntity> notifications;
  final bool isLoading;

  /// Non-null when a background/terminated notification tap requires navigation.
  /// Consumed by a BlocListener in AsemaaApp; cleared via clearNavigation().
  final Map<String, dynamic>? pendingNavigation;

  const NotificationState({
    required this.notifications,
    this.isLoading = false,
    this.pendingNavigation,
  });

  int get unreadCount => notifications.where((n) => !n.isRead).length;
  bool get hasNotifications => notifications.isNotEmpty;
  bool get hasUnreadNotifications => unreadCount > 0;
  bool get shouldShowMarkAllAction =>
      hasNotifications && hasUnreadNotifications;

  NotificationState copyWith({
    List<NotificationEntity>? notifications,
    bool? isLoading,
    Map<String, dynamic>? pendingNavigation,
    bool clearNavigation = false,
  }) {
    return NotificationState(
      notifications: notifications ?? this.notifications,
      isLoading: isLoading ?? this.isLoading,
      pendingNavigation: clearNavigation
          ? null
          : (pendingNavigation ?? this.pendingNavigation),
    );
  }

  @override
  List<Object?> get props => [notifications, isLoading, pendingNavigation];
}
