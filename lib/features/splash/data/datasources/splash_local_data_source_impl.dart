import 'package:asemaa_elkoon/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:asemaa_elkoon/features/shared/auth/session_guard.dart';
import 'package:asemaa_elkoon/features/shared/config/app_config.dart';
import 'package:asemaa_elkoon/features/shared/config/app_role.dart';
import 'package:asemaa_elkoon/features/splash/domain/datasources/splash_local_data_source.dart';
import 'package:asemaa_elkoon/features/splash/domain/entities/splash_auth_result.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Concrete [SplashLocalDataSource] backed by SharedPreferences.
///
/// SharedPreferences is guaranteed to be fully loaded before [bootstrap]
/// calls [runApp], so every read here is synchronous in practice.
///
/// The [Future.delayed] below is intentional: it provides a 150 ms window
/// for the entry animation to begin before the auth result is available,
/// preventing an instant exit that would make the animation undetectable
/// on fast devices.
final class SplashLocalDataSourceImpl implements SplashLocalDataSource {
  // Mirrors the private key in OnboardingLocalDataSourceImpl.
  static const String _onboardingKey = 'onboarding_seen';

  final SessionGuard _sessionGuard;
  final AuthLocalDataSource _authLocalDataSource;
  final SharedPreferences _prefs;
  final AppConfig _config;

  const SplashLocalDataSourceImpl({
    required SessionGuard sessionGuard,
    required AuthLocalDataSource authLocalDataSource,
    required SharedPreferences prefs,
    required AppConfig config,
  }) : _sessionGuard = sessionGuard,
       _authLocalDataSource = authLocalDataSource,
       _prefs = prefs,
       _config = config;

  @override
  Future<SplashAuthResult> resolveAuthStatus() async {
    // Intentional minimum delay — see class doc above.
    await Future<void>.delayed(const Duration(milliseconds: 150));

    // Onboarding gate (user-flavor only; skipped for technician / manager).
    if (_config.showOnboarding) {
      final bool seen = _prefs.getBool(_onboardingKey) ?? false;
      if (!seen) return const SplashOnboardingRequired();
    }

    // Session validity check (token present + role allowed for this flavor).
    if (!_sessionGuard.isSessionValid()) return const SplashUnauthenticated();

    // Role resolution with a safe fallback to the flavor's primary role.
    final AppRole role = parseAppRole(
      _authLocalDataSource.getRole(),
      fallback: _config.primaryRole,
    );
    return SplashAuthenticated(role);
  }
}
