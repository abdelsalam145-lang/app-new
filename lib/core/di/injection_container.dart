import 'package:asemaa_elkoon/core/di/admin_app_di.dart';
import 'package:asemaa_elkoon/core/di/shared_di.dart';
import 'package:asemaa_elkoon/core/di/user_app_di.dart';
import 'package:asemaa_elkoon/core/di/worker_app_di.dart';
import 'package:asemaa_elkoon/features/notifications/di/notifications_di.dart';
import 'package:asemaa_elkoon/features/settings/di/settings_di.dart';
import 'package:asemaa_elkoon/features/shared/config/app_config.dart';
import 'package:asemaa_elkoon/features/shared/config/app_flavor.dart';
import 'package:asemaa_elkoon/features/splash/di/splash_di.dart';
import 'package:get_it/get_it.dart';

final GetIt sl = GetIt.instance;

/// Initialises dependencies for the given flavor and keeps the app runnable.
Future<void> initForFlavor(AppConfig config) async {
  await initShared(sl, config);
  initSplash(sl);
  initNotifications(sl);
  initSettings(sl);

  switch (config.flavor) {
    case AppFlavor.user:
      initUserApp(sl);
    case AppFlavor.technician:
      initTechnicianApp(sl);
    case AppFlavor.manager:
      initManagerApp(sl);
    case AppFlavor.unified:
      initUserApp(sl);
      initTechnicianApp(sl);
      initManagerApp(sl);
  }
}

/// Kept for backward compatibility — user flavor only.
@Deprecated('Use initForFlavor(AppConfig.user) instead.')
Future<void> init() => initForFlavor(AppConfig.user);
