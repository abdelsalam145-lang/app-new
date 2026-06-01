import 'dart:async';

import 'package:asemaa_elkoon/features/notifications/domain/entities/notification_entity.dart';
import 'package:asemaa_elkoon/features/notifications/domain/repositories/notification_repository.dart';
import 'package:asemaa_elkoon/features/notifications/domain/usecases/get_notifications_usecase.dart';
import 'package:asemaa_elkoon/features/notifications/domain/usecases/mark_all_as_read_usecase.dart';
import 'package:asemaa_elkoon/features/notifications/domain/usecases/mark_as_read_usecase.dart';
import 'package:asemaa_elkoon/features/notifications/domain/usecases/refresh_notifications_usecase.dart';
import 'package:asemaa_elkoon/features/notifications/presentation/cubit/notification_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class NotificationCubit extends Cubit<NotificationState> {
  final GetNotificationsUseCase _getNotifications;
  final MarkAsReadUseCase _markAsRead;
  final MarkAllAsReadUseCase _markAllAsRead;
  final RefreshNotificationsUseCase _refreshNotifications;
  final NotificationRepository _repository;

  StreamSubscription<List<NotificationEntity>>? _sub;
  StreamSubscription<Map<String, dynamic>>? _tapSub;
  bool _initialized = false;

  NotificationCubit({
    required GetNotificationsUseCase getNotifications,
    required MarkAsReadUseCase markAsRead,
    required MarkAllAsReadUseCase markAllAsRead,
    required RefreshNotificationsUseCase refreshNotifications,
    required NotificationRepository repository,
  }) : _getNotifications = getNotifications,
       _markAsRead = markAsRead,
       _markAllAsRead = markAllAsRead,
       _refreshNotifications = refreshNotifications,
       _repository = repository,
       super(const NotificationState(notifications: []));

  Future<void> init() async {
    _ensureInitialized();
    await refresh();
  }

  void markAsRead(String id) => _markAsRead(id);

  void markAllAsRead() => _markAllAsRead();

  /// Called by the navigation handler after it has acted on pendingNavigation.
  void clearNavigation() => emit(state.copyWith(clearNavigation: true));

  Future<void> refresh() async {
    _ensureInitialized();
    emit(state.copyWith(notifications: _getNotifications(), isLoading: true));
    try {
      await _repository.reloadLocalNotifications();
      await _refreshNotifications();
    } catch (_) {
      // Keep the latest local/FCM notifications visible if the remote call fails.
    } finally {
      if (!isClosed) {
        emit(
          state.copyWith(notifications: _getNotifications(), isLoading: false),
        );
      }
    }
  }

  void _ensureInitialized() {
    if (_initialized) return;
    _initialized = true;

    // Seed state with currently stored notifications (stream won't replay).
    emit(NotificationState(notifications: _getNotifications()));

    // Subscribe for all future updates from FCM / add calls.
    _sub = _repository.notificationsStream.listen(
      (notifications) => emit(state.copyWith(notifications: notifications)),
    );

    // Subscribe for background notification taps that need navigation.
    _tapSub = _repository.tapPayloads.listen(
      (payload) => emit(state.copyWith(pendingNavigation: payload)),
    );

    // Handle terminated-state tap — captured before cubit existed, so we
    // read it synchronously rather than relying on the broadcast stream.
    final initialPayload = _repository.consumeInitialTapPayload();
    if (initialPayload != null) {
      emit(state.copyWith(pendingNavigation: initialPayload));
    }
  }

  @override
  Future<void> close() {
    _sub?.cancel();
    _tapSub?.cancel();
    return super.close();
  }
}
