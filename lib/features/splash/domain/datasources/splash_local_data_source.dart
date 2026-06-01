import 'package:asemaa_elkoon/features/splash/domain/entities/splash_auth_result.dart';

/// Read-only port that the splash feature uses to evaluate startup auth state.
///
/// Lives in the domain layer so the cubit depends only on this abstraction,
/// never on SharedPreferences or any platform detail. The concrete
/// implementation is injected via DI at runtime (ports-and-adapters pattern).
abstract interface class SplashLocalDataSource {
  /// Inspects local storage to determine the user's authentication state.
  ///
  /// All underlying data (token, role, onboarding flag) is already loaded
  /// into SharedPreferences before [bootstrap] calls [runApp], so this is
  /// effectively synchronous. The [Future] wrapper preserves the async
  /// contract for any future implementation that may need I/O.
  Future<SplashAuthResult> resolveAuthStatus();
}
