import 'package:asemaa_elkoon/features/splash/domain/entities/splash_auth_result.dart';

/// All states the splash screen can occupy during its lifecycle.
sealed class SplashState {
  const SplashState();
}

/// Initial state — cubit constructed but [init] not yet called.
final class SplashIdle extends SplashState {
  const SplashIdle();
}

/// Auth resolution is in progress.
final class SplashResolving extends SplashState {
  const SplashResolving();
}

/// Resolution complete. [authResult] drives the navigation target.
final class SplashReady extends SplashState {
  final SplashAuthResult authResult;

  const SplashReady(this.authResult);
}
