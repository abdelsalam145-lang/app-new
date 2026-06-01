import 'package:asemaa_elkoon/features/shared/config/app_role.dart';

/// Represents the resolved authentication state produced at cold start.
///
/// Sealed so the presentation layer is forced to handle every outcome
/// via exhaustive pattern matching — no runtime routing surprises.
sealed class SplashAuthResult {
  const SplashAuthResult();
}

/// The user has not completed onboarding; show the onboarding flow.
final class SplashOnboardingRequired extends SplashAuthResult {
  const SplashOnboardingRequired();

  @override
  String toString() => 'SplashOnboardingRequired';
}

/// No valid session token was found; show the login screen.
final class SplashUnauthenticated extends SplashAuthResult {
  const SplashUnauthenticated();

  @override
  String toString() => 'SplashUnauthenticated';
}

/// A valid session exists. [role] determines which shell to mount.
final class SplashAuthenticated extends SplashAuthResult {
  final AppRole role;

  const SplashAuthenticated(this.role);

  @override
  String toString() => 'SplashAuthenticated(role: $role)';
}
