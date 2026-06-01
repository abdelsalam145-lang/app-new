import 'package:asemaa_elkoon/features/settings/data/datasources/settings_remote_data_source.dart';
import 'package:asemaa_elkoon/features/settings/domain/entities/support_info.dart';
import 'package:asemaa_elkoon/features/settings/domain/repositories/settings_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsRepositoryImpl implements SettingsRepository {
  static const _notifKey = 'settings_notifications_enabled';

  final SettingsRemoteDataSource _remote;
  final SharedPreferences _prefs;

  const SettingsRepositoryImpl({
    required SettingsRemoteDataSource remote,
    required SharedPreferences prefs,
  }) : _remote = remote,
       _prefs = prefs;

  @override
  bool getNotificationsEnabled() => _prefs.getBool(_notifKey) ?? true;

  @override
  Future<void> toggleNotifications(bool enabled) async {
    await _remote.toggleNotifications(enabled);
    await _prefs.setBool(_notifKey, enabled);
  }

  @override
  Future<String> getTerms() => _remote.getTerms();

  @override
  Future<String> getPolicy() => _remote.getPolicy();

  @override
  Future<SupportInfo> getSupport() => _remote.getSupport();
}
