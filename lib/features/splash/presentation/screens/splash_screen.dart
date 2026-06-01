import 'dart:async';
import 'dart:developer';

import 'package:asemaa_elkoon/core/constants/custom_images.dart';
import 'package:asemaa_elkoon/core/di/injection_container.dart' as di;
import 'package:asemaa_elkoon/features/auth/presentation/screens/login_screen.dart';
import 'package:asemaa_elkoon/features/onboarding/presentation/cubit/onboarding_cubit.dart';
import 'package:asemaa_elkoon/features/onboarding/presentation/screens/onboarding_screen.dart';
import 'package:asemaa_elkoon/features/shared/config/app_role.dart';
import 'package:asemaa_elkoon/features/shared/navigation/app_shell_resolver.dart';
import 'package:asemaa_elkoon/features/splash/domain/entities/splash_auth_result.dart';
import 'package:asemaa_elkoon/features/splash/presentation/cubit/splash_cubit.dart';
import 'package:asemaa_elkoon/features/splash/presentation/cubit/splash_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Launch screen shown exactly once at cold start.
///
/// Timeline:
/// 1. The logo slides in from the side to the middle of the screen.
/// 2. It pauses in the middle while auth resolution completes.
/// 3. It moves upward until it disappears and the splash canvas fades out.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  static const String _log = 'SplashScreen';
  static const double _logoSize = 160;

  late final AnimationController _ctrl;
  late final Animation<double> _logoFade;
  late final Animation<double> _logoScale;
  late final Animation<double> _logoSlideFactor;
  late final Animation<double> _logoLiftFactor;
  late final Animation<double> _canvasFade;

  final Completer<SplashAuthResult> _authCompleter = Completer();
  bool _sequenceStarted = false;

  @override
  void initState() {
    super.initState();
    _applySystemUiStyle();
    _initAnimations();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_sequenceStarted) return;
    _sequenceStarted = true;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      context.read<SplashCubit>().init();
      unawaited(_runSequence());
    });
  }

  void _applySystemUiStyle() {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        systemNavigationBarColor: Colors.white,
      ),
    );
  }

  void _initAnimations() {
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    );

    _logoFade = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _ctrl,
        curve: const Interval(0.0, 0.28, curve: Curves.easeOut),
      ),
    );

    _logoScale = Tween<double>(begin: 0.94, end: 1.0).animate(
      CurvedAnimation(
        parent: _ctrl,
        curve: const Interval(0.0, 0.42, curve: Curves.easeOutCubic),
      ),
    );

    _logoSlideFactor = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(
        parent: _ctrl,
        curve: const Interval(0.0, 0.42, curve: Curves.easeOutCubic),
      ),
    );

    _logoLiftFactor = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _ctrl,
        curve: const Interval(0.70, 0.88, curve: Curves.easeInOutCubic),
      ),
    );

    _canvasFade = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(
        parent: _ctrl,
        curve: const Interval(0.84, 1.0, curve: Curves.easeIn),
      ),
    );
  }

  Future<void> _runSequence() async {
    await _ctrl.animateTo(0.62);
    if (!mounted) return;

    final SplashAuthResult result = await _authCompleter.future;
    log('routing to: $result', name: _log);

    await _ctrl.animateTo(1.0);
    if (!mounted) return;

    _navigateTo(result);
  }

  void _navigateTo(SplashAuthResult result) {
    Navigator.of(context).pushReplacement(
      PageRouteBuilder<void>(
        transitionDuration: Duration.zero,
        reverseTransitionDuration: Duration.zero,
        pageBuilder: (_, _, _) => _buildTarget(result),
      ),
    );
  }

  Widget _buildTarget(SplashAuthResult result) => switch (result) {
    SplashOnboardingRequired() => BlocProvider(
      create: (_) => di.sl<OnboardingCubit>(),
      child: const OnboardingScreen(),
    ),
    SplashUnauthenticated() => const LoginScreen(),
    SplashAuthenticated(:final AppRole role) => AppShellResolver(
      di.sl(),
    ).resolveAuthenticatedShell(role: role),
  };

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final Size screenSize = MediaQuery.sizeOf(context);
    final bool isRtl = Directionality.of(context) == TextDirection.rtl;
    final double horizontalTravel = screenSize.width * 0.46;
    final double verticalLift = (screenSize.height / 2) + (_logoSize * 1.2);
    final double slideDirection = isRtl ? 1.0 : -1.0;

    return BlocListener<SplashCubit, SplashState>(
      listener: (_, SplashState state) {
        if (state is SplashReady && !_authCompleter.isCompleted) {
          _authCompleter.complete(state.authResult);
        }
      },
      child: AnimatedBuilder(
        animation: _ctrl,
        child: Image.asset(Images.logoo, width: _logoSize, fit: BoxFit.contain),
        builder: (_, Widget? logo) {
          final Offset logoOffset = Offset(
            slideDirection * horizontalTravel * _logoSlideFactor.value,
            -verticalLift * _logoLiftFactor.value,
          );

          return Opacity(
            opacity: _canvasFade.value,
            child: Scaffold(
              backgroundColor: Colors.white,
              body: SizedBox.expand(
                child: Center(
                  child: Transform.translate(
                    offset: logoOffset,
                    child: Opacity(
                      opacity: _logoFade.value,
                      child: Transform.scale(
                        scale: _logoScale.value,
                        child: logo,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
