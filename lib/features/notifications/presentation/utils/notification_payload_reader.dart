class NotificationPayloadReader {
  const NotificationPayloadReader._();

  static Map<String, dynamic> normalize(Map<String, dynamic> payload) {
    final nestedData = _asStringKeyMap(payload['data']);
    if (nestedData.isEmpty) return Map<String, dynamic>.from(payload);

    return <String, dynamic>{...nestedData, ...payload};
  }

  static int? orderId(Map<String, dynamic> payload) {
    final normalized = normalize(payload);
    final nestedData = _asStringKeyMap(normalized['data']);

    for (final key in const ['order_id', 'orderId', 'id']) {
      final value = int.tryParse(nestedData[key]?.toString() ?? '');
      if (value != null) return value;
    }

    for (final key in const ['order_id', 'orderId']) {
      final value = int.tryParse(normalized[key]?.toString() ?? '');
      if (value != null) return value;
    }

    final nestedOrder = _asStringKeyMap(normalized['order']);
    for (final key in const ['id', 'order_id', 'orderId']) {
      final value = int.tryParse(nestedOrder[key]?.toString() ?? '');
      if (value != null) return value;
    }

    final directId = int.tryParse(normalized['id']?.toString() ?? '');
    if (directId != null) return directId;

    return null;
  }

  static String type(Map<String, dynamic> payload) {
    return readText(normalize(payload), const ['type', 'notification_type']);
  }

  static String status(Map<String, dynamic> payload) {
    return readText(normalize(payload), const ['status']);
  }

  static String city(Map<String, dynamic> payload) {
    return readText(normalize(payload), const ['city', 'manager_city']);
  }

  static String readText(Map<String, dynamic> payload, List<String> keys) {
    for (final key in keys) {
      final value = payload[key]?.toString().trim() ?? '';
      if (value.isNotEmpty) return value;
    }
    return '';
  }

  static String normalizeToken(Object? value) {
    return value
            ?.toString()
            .trim()
            .toLowerCase()
            .replaceAll('-', '_')
            .replaceAll(' ', '_') ??
        '';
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
