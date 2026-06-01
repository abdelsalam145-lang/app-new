import 'package:asemaa_elkoon/core/di/injection_container.dart' as di;
import 'package:asemaa_elkoon/features/manager_orders/presentation/shell/manager_shell.dart';
import 'package:asemaa_elkoon/features/shared/config/app_config.dart';
import 'package:asemaa_elkoon/features/shared/config/app_role.dart';
import 'package:asemaa_elkoon/features/shared/config/app_shell.dart';
import 'package:asemaa_elkoon/features/splash/presentation/cubit/splash_cubit.dart';
import 'package:asemaa_elkoon/features/splash/presentation/screens/splash_screen.dart';
import 'package:asemaa_elkoon/features/user_app/presentation/shell/user_shell.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/shell/technician_shell.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AppShellResolver {
  final AppConfig config;

  const AppShellResolver(this.config);

  /// Returns the splash screen wrapped with its [SplashCubit].
  ///
  /// Auth-state resolution (token, role, onboarding) now happens inside
  /// [SplashCubit] rather than in [bootstrap], keeping startup concerns
  /// cleanly separated from infra initialisation.
  Widget resolveHome() {
    return BlocProvider<SplashCubit>(
      create: (_) => di.sl<SplashCubit>(),
      child: const SplashScreen(),
    );
  }

  /// Mounts the shell that matches [role].
  ///
  /// Called by [SplashScreen] after auth resolution and by any flow that
  /// re-authenticates (e.g. post-login navigation).
  Widget resolveAuthenticatedShell({AppRole? role}) {
    final AppRole resolved = role ?? _roleFromConfig();
    return switch (resolved) {
      AppRole.user => const UserShell(),
      AppRole.technician => const TechnicianShell(),
      AppRole.manager => const ManagerShell(),
    };
  }

  AppRole _roleFromConfig() {
    return switch (config.initialShell) {
      AppShell.user => AppRole.user,
      AppShell.technician => AppRole.technician,
      AppShell.manager => AppRole.manager,
    };
  }
}
