import 'dart:async';
import 'dart:developer';

import 'package:asemaa_elkoon/core/constants/theme/app_theme.dart';
import 'package:asemaa_elkoon/core/di/injection_container.dart' as di;
import 'package:asemaa_elkoon/core/localization/presentation/cubit/language_cubit.dart';
import 'package:asemaa_elkoon/core/localization/presentation/cubit/language_state.dart';
import 'package:asemaa_elkoon/core/widgets/dismiss_keyboard_on_tap.dart';
import 'package:asemaa_elkoon/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:asemaa_elkoon/features/notifications/presentation/cubit/notification_cubit.dart';
import 'package:asemaa_elkoon/features/notifications/presentation/cubit/notification_state.dart';
import 'package:asemaa_elkoon/features/notifications/presentation/screens/notifications_screen.dart';
import 'package:asemaa_elkoon/features/notifications/presentation/utils/notification_route_resolver.dart';
import 'package:asemaa_elkoon/features/shared/config/app_config.dart';
import 'package:asemaa_elkoon/features/shared/navigation/app_shell_resolver.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AsemaaApp extends StatefulWidget {
  final AppConfig config;

  const AsemaaApp({super.key, required this.config});

  @override
  State<AsemaaApp> createState() => _AsemaaAppState();
}

class _AsemaaAppState extends State<AsemaaApp> with WidgetsBindingObserver {
  static const _logName = 'AsemaaApp';

  final _navigatorKey = GlobalKey<NavigatorState>();
  late final NotificationCubit _notificationCubit;
  late final NotificationRouteResolver _notificationRouteResolver;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _notificationCubit = di.sl<NotificationCubit>();
    _notificationRouteResolver = NotificationRouteResolver(
      authLocalDataSource: di.sl(),
    );
    WidgetsBinding.instance.addPostFrameCallback((_) {
      unawaited(_notificationCubit.init());
    });
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed) return;
    unawaited(_notificationCubit.refresh());
  }

  void _handleNotificationTap(BuildContext ctx, Map<String, dynamic> data) {
    ctx.read<NotificationCubit>().clearNavigation();

    final nav = _navigatorKey.currentState;
    if (nav == null) return;

    log('handling notification tap payload=$data', name: _logName);
    final route = _notificationRouteResolver.resolve(data);
    if (route == null) {
      log(
        'notification route unresolved, falling back to notifications screen',
        name: _logName,
      );
      nav.push(
        MaterialPageRoute<void>(
          builder: (_) => const NotificationsScreen(showBackButton: true),
        ),
      );
      return;
    }

    nav.push(route);
  }

  @override
  Widget build(BuildContext context) {
    final resolver = AppShellResolver(widget.config);

    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => di.sl<LanguageCubit>()..getSavedLanguage()),
        BlocProvider(create: (_) => di.sl<AuthCubit>()),
        BlocProvider.value(value: _notificationCubit),
      ],
      child: BlocListener<NotificationCubit, NotificationState>(
        listenWhen: (prev, curr) => curr.pendingNavigation != null,
        listener: (ctx, state) =>
            _handleNotificationTap(ctx, state.pendingNavigation!),
        child: BlocBuilder<LanguageCubit, LanguageState>(
          builder: (context, state) {
            return MaterialApp(
              navigatorKey: _navigatorKey,
              title: widget.config.appName,
              theme: AppTheme.light,
              locale: state.locale,
              supportedLocales: AppLocalizations.supportedLocales,
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              debugShowCheckedModeBanner: false,
              builder: (context, child) =>
                  DismissKeyboardOnTap(child: child ?? const SizedBox.shrink()),
              home: resolver.resolveHome(),
            );
          },
        ),
      ),
    );
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }
}
