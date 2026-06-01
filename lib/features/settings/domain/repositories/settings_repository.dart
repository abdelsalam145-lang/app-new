import 'package:asemaa_elkoon/features/settings/domain/entities/support_info.dart';

abstract class SettingsRepository {
  Future<void> toggleNotifications(bool enabled);
  Future<String> getTerms();
  Future<String> getPolicy();
  Future<SupportInfo> getSupport();
  bool getNotificationsEnabled();
}
