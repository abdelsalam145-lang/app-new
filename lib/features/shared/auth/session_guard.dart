import 'package:asemaa_elkoon/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:asemaa_elkoon/features/shared/config/app_config.dart';
import 'package:asemaa_elkoon/features/shared/config/app_flavor.dart';
import 'package:asemaa_elkoon/features/shared/config/app_role.dart';

class SessionGuard {
  final AuthLocalDataSource _localDataSource;
  final AppConfig _config;

  const SessionGuard({
    required AuthLocalDataSource localDataSource,
    required AppConfig config,
  }) : _localDataSource = localDataSource,
       _config = config;

  bool isSessionValid() {
    final token = _localDataSource.getToken();
    if (token == null) return false;

    final roleStr = _localDataSource.getRole();
    if (roleStr == null) {
      // Legacy session without a persisted role: allow user and unified flavors.
      return _config.flavor == AppFlavor.user ||
          _config.flavor == AppFlavor.unified;
    }

    final role = parseAppRole(roleStr);

    return _config.allowedSessionRoles.contains(role);
  }
}
