import 'package:asemaa_elkoon/features/shared/config/app_role.dart';

class NotificationRecipientResolver {
  const NotificationRecipientResolver._();

  static AppRole resolve(
    Map<String, dynamic> payload, {
    required AppRole fallbackRole,
  }) {
    return _resolveKnown(payload) ?? fallbackRole;
  }

  static AppRole? resolveStrict(Map<String, dynamic> payload) {
    return _resolveKnown(payload);
  }

  static AppRole? _resolveKnown(Map<String, dynamic> payload) {
    final normalizedPayload = _normalize(payload);
    final type = _normalizeToken(
      _readText(normalizedPayload, const ['type', 'notification_type']),
    );

    switch (type) {
      case 'notify_user_status':
      case 'maintenance_order':
      case 'maintenance':
      case 'maintenance_reminder':
        return AppRole.user;
      case 'manual_notification':
        return _roleFromText(
          _readText(normalizedPayload, const ['recipient_role', 'role']),
        );
      case 'new_order':
      case 'order_created':
      case 'cancel_order':
      case 'order_cancelled':
      case 'order_canceled':
      case 'technician_change_status':
      case 'change_status':
      case 'status_update':
        return AppRole.manager;
      case 'assign_technician':
      case 'technician_assigned':
      case 'order_assigned':
      case 'technician_rejected':
        return AppRole.technician;
      default:
        return null;
    }
  }

  static bool matchesSessionRole(
    Map<String, dynamic> payload, {
    required AppRole sessionRole,
  }) {
    return resolve(payload, fallbackRole: sessionRole) == sessionRole;
  }

  static bool matchesSessionRoleStrict(
    Map<String, dynamic> payload, {
    required AppRole sessionRole,
  }) {
    return resolveStrict(payload) == sessionRole;
  }

  static Map<String, dynamic> _normalize(Map<String, dynamic> payload) {
    final nestedData = _asStringKeyMap(payload['data']);
    if (nestedData.isEmpty) return Map<String, dynamic>.from(payload);
    return <String, dynamic>{...nestedData, ...payload};
  }

  static String _readText(Map<String, dynamic> payload, List<String> keys) {
    for (final key in keys) {
      final value = payload[key]?.toString().trim() ?? '';
      if (value.isNotEmpty) return value;
    }
    return '';
  }

  static String _normalizeToken(Object? value) {
    return value
            ?.toString()
            .trim()
            .toLowerCase()
            .replaceAll('-', '_')
            .replaceAll(' ', '_') ??
        '';
  }

  static AppRole? _roleFromText(String value) {
    switch (_normalizeToken(value)) {
      case 'user':
        return AppRole.user;
      case 'technician':
      case 'worker':
        return AppRole.technician;
      case 'manager':
      case 'admin':
        return AppRole.manager;
    }
    return null;
  }

  static Map<String, dynamic> _asStringKeyMap(dynamic value) {
    if (value is Map<String, dynamic>) {
      return value;
    }
    if (value is Map) {
      return Map<String, dynamic>.from(value);
    }
    return const <String, dynamic>{};
  }
}
