import 'package:asemaa_elkoon/features/shared/config/app_flavor.dart';
import 'package:asemaa_elkoon/features/shared/config/app_role.dart';
import 'package:asemaa_elkoon/features/shared/config/app_shell.dart';
import 'package:asemaa_elkoon/features/shared/config/auth_flow_type.dart';
import 'package:equatable/equatable.dart';

class AppConfig extends Equatable {
  final AppFlavor flavor;
  final String appName;
  final String bundleId;
  final AppRole primaryRole;
  final List<AppRole> allowedSessionRoles;
  final AuthFlowType authFlowType;
  final bool showOnboarding;
  final AppShell initialShell;

  const AppConfig({
    required this.flavor,
    required this.appName,
    required this.bundleId,
    required this.primaryRole,
    required this.allowedSessionRoles,
    required this.authFlowType,
    required this.showOnboarding,
    required this.initialShell,
  });

  static const AppConfig user = AppConfig(
    flavor: AppFlavor.user,
    appName: 'عاصمة الكون',
    bundleId: 'com.example.asemaa_elkoon',
    primaryRole: AppRole.user,
    allowedSessionRoles: [AppRole.user],
    authFlowType: AuthFlowType.registerAndLogin,
    showOnboarding: true,
    initialShell: AppShell.user,
  );

  static const AppConfig technician = AppConfig(
    flavor: AppFlavor.technician,
    appName: 'عاصمة الكون - عامل',
    bundleId: 'com.example.asemaa_elkoon.worker',
    primaryRole: AppRole.technician,
    allowedSessionRoles: [AppRole.technician],
    authFlowType: AuthFlowType.loginOnly,
    showOnboarding: false,
    initialShell: AppShell.technician,
  );

  static const AppConfig manager = AppConfig(
    flavor: AppFlavor.manager,
    appName: 'عاصمة الكون - إدارة',
    bundleId: 'com.example.asemaa_elkoon.admin',
    primaryRole: AppRole.manager,
    allowedSessionRoles: [AppRole.manager],
    authFlowType: AuthFlowType.loginOnly,
    showOnboarding: false,
    initialShell: AppShell.manager,
  );

  static const AppConfig unified = AppConfig(
    flavor: AppFlavor.unified,
    appName: 'عاصمة الكون',
    bundleId: 'com.example.asemaa_elkoon',
    primaryRole: AppRole.user,
    allowedSessionRoles: [AppRole.user, AppRole.technician, AppRole.manager],
    authFlowType: AuthFlowType.registerAndLogin,
    showOnboarding: true,
    initialShell: AppShell.user,
  );

  @override
  List<Object?> get props => [flavor, bundleId];
}
