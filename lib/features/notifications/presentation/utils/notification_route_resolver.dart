import 'dart:developer';

import 'package:asemaa_elkoon/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:asemaa_elkoon/features/manager_orders/presentation/screens/manager_order_details_screen.dart';
import 'package:asemaa_elkoon/features/order_details/presentation/screens/order_details_screen.dart';
import 'package:asemaa_elkoon/features/notifications/presentation/utils/notification_payload_reader.dart';
import 'package:asemaa_elkoon/features/notifications/shared/notification_recipient_resolver.dart';
import 'package:asemaa_elkoon/features/shared/config/app_role.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/screens/technician_order_details_screen.dart';
import 'package:flutter/material.dart';

class NotificationRouteResolver {
  static const _logName = 'NotificationRouteResolver';

  final AuthLocalDataSource authLocalDataSource;

  const NotificationRouteResolver({required this.authLocalDataSource});

  Route<dynamic>? resolve(Map<String, dynamic> payload) {
    final normalizedPayload = NotificationPayloadReader.normalize(payload);
    final sessionRole = parseAppRole(authLocalDataSource.getRole());
    final orderId = NotificationPayloadReader.orderId(normalizedPayload);
    final type = NotificationPayloadReader.type(normalizedPayload);
    final targetRole = resolveRecipientRole(
      normalizedPayload,
      fallbackRole: sessionRole,
    );

    log(
      'resolve payload=$payload normalized=$normalizedPayload '
      'sessionRole=$sessionRole targetRole=$targetRole '
      'orderId=$orderId type=$type',
      name: _logName,
    );

    if (orderId == null) {
      log('resolve aborted: missing order id', name: _logName);
      return null;
    }

    if (targetRole == AppRole.technician) {
      return TechnicianOrderDetailsScreen.route(orderId: orderId);
    }

    if (targetRole == AppRole.manager) {
      return ManagerOrderDetailsScreen.route(
        orderId: orderId,
        managerCity: NotificationPayloadReader.city(normalizedPayload),
      );
    }

    return OrderDetailsScreen.route(orderId: orderId);
  }

  static AppRole resolveRecipientRole(
    Map<String, dynamic> payload, {
    required AppRole fallbackRole,
  }) {
    return NotificationRecipientResolver.resolve(
      payload,
      fallbackRole: fallbackRole,
    );
  }
}
