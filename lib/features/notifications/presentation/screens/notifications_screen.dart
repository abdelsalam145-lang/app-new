import 'dart:developer';

import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/core/di/injection_container.dart' as di;
import 'package:asemaa_elkoon/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:asemaa_elkoon/features/notifications/domain/entities/notification_entity.dart';
import 'package:asemaa_elkoon/features/notifications/presentation/cubit/notification_cubit.dart';
import 'package:asemaa_elkoon/features/notifications/presentation/cubit/notification_state.dart';
import 'package:asemaa_elkoon/features/notifications/presentation/utils/notification_route_resolver.dart';
import 'package:asemaa_elkoon/features/notifications/presentation/widgets/notifications_empty_scroll_view.dart';
import 'package:asemaa_elkoon/features/notifications/presentation/widgets/notifications_grouped_list.dart';
import 'package:asemaa_elkoon/features/notifications/presentation/widgets/notifications_header.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class NotificationsScreen extends StatefulWidget {
  final bool showBackButton;

  const NotificationsScreen({super.key, this.showBackButton = false});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  static const _logName = 'NotificationsScreen';

  late final NotificationRouteResolver _routeResolver;

  @override
  void initState() {
    super.initState();
    _routeResolver = NotificationRouteResolver(
      authLocalDataSource: di.sl<AuthLocalDataSource>(),
    );
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => _refreshNotifications(),
    );
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    final localizations = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: BlocBuilder<NotificationCubit, NotificationState>(
          builder: (context, state) {
            return Column(
              children: [
                NotificationsHeader(
                  unreadCount: state.unreadCount,
                  localizations: localizations,
                  showBackButton: widget.showBackButton,
                ),
                if (state.isLoading)
                  const LinearProgressIndicator(minHeight: 2),
                Expanded(
                  child: RefreshIndicator(
                    onRefresh: () => _refreshNotifications(),
                    child: state.hasNotifications
                        ? NotificationsGroupedList(
                            notifications: state.notifications,
                            localizations: localizations,
                            onNotificationTap: _handleNotificationTap,
                          )
                        : const NotificationsEmptyScrollView(),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Future<void> _refreshNotifications() {
    return context.read<NotificationCubit>().refresh();
  }

  void _handleNotificationTap(NotificationEntity notification) {
    log(
      'tap notificationId=${notification.id} data=${notification.data}',
      name: _logName,
    );

    if (!notification.isRead) {
      context.read<NotificationCubit>().markAsRead(notification.id);
    }

    final route = _routeResolver.resolve(notification.data);
    if (route == null) {
      log('tap aborted: route resolver returned null', name: _logName);
      return;
    }

    Navigator.of(context).push(route);
  }
}
