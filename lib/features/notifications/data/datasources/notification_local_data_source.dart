import 'dart:async';
import 'dart:convert';
import 'package:asemaa_elkoon/core/services/app_locale_provider.dart';
import 'package:asemaa_elkoon/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:asemaa_elkoon/features/notifications/data/models/notification_model.dart';
import 'package:asemaa_elkoon/features/notifications/shared/notification_recipient_resolver.dart';
import 'package:asemaa_elkoon/features/shared/config/app_role.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract class NotificationLocalDataSource {
  List<NotificationModel> getAll();
  int getUnreadCount();
  void add(NotificationModel notification);
  void syncFromRemote(List<NotificationModel> notifications);
  Future<void> reloadFromStorage();
  void markAsRead(String id);
  void markAllAsRead();
  Stream<List<NotificationModel>> get stream;
}

class NotificationLocalDataSourceImpl implements NotificationLocalDataSource {
  static const _storageKeyPrefix = 'notifications_cache_v2';

  final SharedPreferences _prefs;
  final AuthLocalDataSource _authLocalDataSource;
  final List<NotificationModel> _notifications = [];
  final _controller = StreamController<List<NotificationModel>>.broadcast();

  NotificationLocalDataSourceImpl({
    required SharedPreferences prefs,
    required AuthLocalDataSource authLocalDataSource,
  }) : _prefs = prefs,
       _authLocalDataSource = authLocalDataSource {
    _hydrateFromPrefs();
  }

  @override
  List<NotificationModel> getAll() {
    _hydrateFromPrefs();
    return List.unmodifiable(_notifications);
  }

  @override
  int getUnreadCount() {
    _hydrateFromPrefs();
    return _notifications.where((notification) => !notification.isRead).length;
  }

  @override
  void add(NotificationModel notification) {
    _hydrateFromPrefs();
    if (!_hasActiveSession(_authLocalDataSource)) return;
    if (!_isForCurrentSession(notification.data)) return;
    if (_notifications.any((item) => item.id == notification.id)) return;

    _notifications.insert(0, notification);
    _persistAndEmit();
  }

  @override
  void syncFromRemote(List<NotificationModel> notifications) {
    _hydrateFromPrefs();
    if (!_hasActiveSession(_authLocalDataSource)) return;

    final filteredIncoming = notifications
        .where((notification) => _isForCurrentSession(notification.data))
        .toList(growable: false);

    final existingReadMap = {
      for (final notification in _notifications)
        notification.id: notification.isRead,
    };

    final merged = <NotificationModel>[
      for (final notification in filteredIncoming)
        existingReadMap[notification.id] == true
            ? notification.withRead()
            : notification,
    ];

    final remoteIds = merged.map((item) => item.id).toSet();
    for (final localNotification in _notifications) {
      if (remoteIds.contains(localNotification.id)) continue;
      merged.add(localNotification);
    }

    _notifications
      ..clear()
      ..addAll(merged);
    _persistAndEmit();
  }

  @override
  void markAsRead(String id) {
    _hydrateFromPrefs();
    if (!_hasActiveSession(_authLocalDataSource)) return;
    final index = _notifications.indexWhere(
      (notification) => notification.id == id,
    );
    if (index == -1) return;

    _notifications[index] = _notifications[index].withRead();
    _persistAndEmit();
  }

  @override
  void markAllAsRead() {
    _hydrateFromPrefs();
    if (!_hasActiveSession(_authLocalDataSource)) return;
    for (var index = 0; index < _notifications.length; index++) {
      if (!_notifications[index].isRead) {
        _notifications[index] = _notifications[index].withRead();
      }
    }
    _persistAndEmit();
  }

  @override
  Stream<List<NotificationModel>> get stream => _controller.stream;

  @override
  Future<void> reloadFromStorage() async {
    await _prefs.reload();
    _hydrateFromPrefs();
    _controller.add(List.unmodifiable(_notifications));
  }

  void dispose() => _controller.close();

  static Future<bool> shouldHandleRemoteMessage(RemoteMessage message) async {
    final prefs = await SharedPreferences.getInstance();
    final authLocalDataSource = AuthLocalDataSourceImpl(prefs: prefs);
    if (!_hasActiveSession(authLocalDataSource)) return false;
    final role = _sessionRole(authLocalDataSource);
    if (role == null) return false;
    return NotificationRecipientResolver.matchesSessionRoleStrict(
      message.data,
      sessionRole: role,
    );
  }

  static Future<void> persistRemoteMessage(RemoteMessage message) async {
    final prefs = await SharedPreferences.getInstance();
    await AppLocaleProvider.load();
    if (!await shouldHandleRemoteMessage(message)) {
      return;
    }
    final authLocalDataSource = AuthLocalDataSourceImpl(prefs: prefs);
    final storageKey = _storageKeyFor(authLocalDataSource);
    if (storageKey == null) return;

    final notifications = _readStoredNotifications(prefs, storageKey);
    final incoming = NotificationModel.fromRemoteMessage(message);

    if (notifications.any((notification) => notification.id == incoming.id)) {
      return;
    }

    notifications.insert(0, incoming);
    notifications.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    await _writeStoredNotifications(prefs, storageKey, notifications);
  }

  void _hydrateFromPrefs() {
    final storageKey = _storageKeyFor(_authLocalDataSource);
    if (storageKey == null) {
      _notifications.clear();
      return;
    }

    final stored = _readStoredNotifications(_prefs, storageKey);
    final filtered = stored
        .where((notification) => _isForCurrentSession(notification.data))
        .toList(growable: true);
    _notifications
      ..clear()
      ..addAll(filtered);

    if (filtered.length != stored.length) {
      unawaited(_writeStoredNotifications(_prefs, storageKey, filtered));
    }
  }

  bool _isForCurrentSession(Map<String, dynamic> payload) {
    return NotificationRecipientResolver.matchesSessionRole(
      payload,
      sessionRole: parseAppRole(_authLocalDataSource.getRole()),
    );
  }

  void _persistAndEmit() {
    final storageKey = _storageKeyFor(_authLocalDataSource);
    if (storageKey == null) return;

    _notifications.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    unawaited(_writeStoredNotifications(_prefs, storageKey, _notifications));
    _controller.add(List.unmodifiable(_notifications));
  }

  static List<NotificationModel> _readStoredNotifications(
    SharedPreferences prefs,
    String storageKey,
  ) {
    final raw = prefs.getString(storageKey);
    if (raw == null || raw.isEmpty) return <NotificationModel>[];

    try {
      final decoded = jsonDecode(raw);
      if (decoded is! List) return <NotificationModel>[];

      return decoded
          .whereType<Map>()
          .map(
            (item) => NotificationModel.fromStorageJson(
              Map<String, dynamic>.from(item),
            ),
          )
          .where((notification) => notification.id.isNotEmpty)
          .toList(growable: true)
        ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    } catch (_) {
      return <NotificationModel>[];
    }
  }

  static Future<void> _writeStoredNotifications(
    SharedPreferences prefs,
    String storageKey,
    List<NotificationModel> notifications,
  ) {
    final encoded = jsonEncode(
      notifications
          .map((notification) => notification.toStorageJson())
          .toList(growable: false),
    );
    return prefs.setString(storageKey, encoded);
  }

  static String? _storageKeyFor(AuthLocalDataSource authLocalDataSource) {
    final role = _sessionRole(authLocalDataSource);
    final accountKey = _accountKeyFor(authLocalDataSource);
    if (role == null || accountKey == null || accountKey.isEmpty) {
      return null;
    }

    return '$_storageKeyPrefix::${role.name}::$accountKey';
  }

  static bool _hasActiveSession(AuthLocalDataSource authLocalDataSource) {
    final token = _tokenFor(authLocalDataSource);
    final accountKey = _accountKeyFor(authLocalDataSource);
    return token.isNotEmpty &&
        _sessionRole(authLocalDataSource) != null &&
        accountKey != null &&
        accountKey.isNotEmpty;
  }

  static AppRole? _sessionRole(AuthLocalDataSource authLocalDataSource) {
    final rawRole = authLocalDataSource.getRole()?.trim();
    if (rawRole == null || rawRole.isEmpty) return null;
    return parseAppRole(rawRole);
  }

  static String? _accountKeyFor(AuthLocalDataSource authLocalDataSource) {
    final savedKey = authLocalDataSource.getNotificationAccountKey()?.trim();
    if (savedKey != null && savedKey.isNotEmpty) return savedKey;

    final token = _tokenFor(authLocalDataSource);
    if (token.isEmpty) return null;
    return 'legacy-${_stableTokenHash(token)}';
  }

  static String _tokenFor(AuthLocalDataSource authLocalDataSource) {
    return authLocalDataSource.getToken()?.trim() ?? '';
  }

  static String _stableTokenHash(String token) {
    var hash = 0x811c9dc5;
    for (final codeUnit in token.codeUnits) {
      hash ^= codeUnit;
      hash = (hash * 0x01000193) & 0xffffffff;
    }
    return hash.toRadixString(16).padLeft(8, '0');
  }
}
