import 'package:shared_preferences/shared_preferences.dart';

abstract class AuthLocalDataSource {
  Future<void> saveToken(String token);
  String? getToken();
  Future<void> clearToken();
  Future<void> saveRole(String role);
  String? getRole();
  Future<void> clearRole();
  Future<void> saveFcmToken(String fcmToken);
  String? getSavedFcmToken();
  Future<void> saveNotificationAccountKey(String accountKey);
  String? getNotificationAccountKey();
  Future<void> clearNotificationAccountKey();
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  static const _tokenKey = 'auth_token';
  static const _roleKey = 'auth_role';
  static const _fcmTokenKey = 'last_sent_fcm_token';
  static const _notificationAccountKey = 'notification_account_key';

  final SharedPreferences _prefs;

  AuthLocalDataSourceImpl({required SharedPreferences prefs}) : _prefs = prefs;

  @override
  Future<void> saveToken(String token) => _prefs.setString(_tokenKey, token);

  @override
  String? getToken() => _prefs.getString(_tokenKey);

  @override
  Future<void> clearToken() => _prefs.remove(_tokenKey);

  @override
  Future<void> saveRole(String role) => _prefs.setString(_roleKey, role);

  @override
  String? getRole() => _prefs.getString(_roleKey);

  @override
  Future<void> clearRole() => _prefs.remove(_roleKey);

  @override
  Future<void> saveFcmToken(String fcmToken) =>
      _prefs.setString(_fcmTokenKey, fcmToken);

  @override
  String? getSavedFcmToken() => _prefs.getString(_fcmTokenKey);

  @override
  Future<void> saveNotificationAccountKey(String accountKey) =>
      _prefs.setString(_notificationAccountKey, accountKey);

  @override
  String? getNotificationAccountKey() =>
      _prefs.getString(_notificationAccountKey);

  @override
  Future<void> clearNotificationAccountKey() =>
      _prefs.remove(_notificationAccountKey);
}
