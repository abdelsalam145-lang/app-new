import 'dart:developer';

import 'package:asemaa_elkoon/features/splash/domain/entities/splash_auth_result.dart';
import 'package:asemaa_elkoon/features/splash/domain/usecases/resolve_auth_status_usecase.dart';
import 'package:asemaa_elkoon/features/splash/presentation/cubit/splash_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Evaluates startup authentication state and emits typed states.
///
/// The screen drives animation timing independently; the cubit's sole
/// responsibility is resolving [SplashAuthResult] and broadcasting it
/// via [SplashReady] so any listener can react.
final class SplashCubit extends Cubit<SplashState> {
  static const String _log = 'SplashCubit';

  final ResolveAuthStatusUseCase _resolveAuthStatus;

  SplashCubit(this._resolveAuthStatus) : super(const SplashIdle());

  /// Resolves authentication state from local storage.
  ///
  /// Returns the [SplashAuthResult] directly so the screen can coordinate
  /// animation timing without coupling to the Bloc stream. Also emits
  /// [SplashReady] for any independent observer (e.g. analytics, tests).
  ///
  /// On unexpected failure, falls back to [SplashUnauthenticated] so the
  /// app always routes somewhere safe instead of freezing on the splash.
  Future<SplashAuthResult> init() async {
    if (isClosed) return const SplashUnauthenticated();

    emit(const SplashResolving());

    try {
      final SplashAuthResult result = await _resolveAuthStatus();
      log('resolved → $result', name: _log);
      if (!isClosed) emit(SplashReady(result));
      return result;
    } catch (error, stackTrace) {
      log(
        'resolution failed — routing to login as safe fallback',
        name: _log,
        error: error,
        stackTrace: stackTrace,
      );
      const SplashAuthResult fallback = SplashUnauthenticated();
      if (!isClosed) emit(const SplashReady(fallback));
      return fallback;
    }
  }
}
