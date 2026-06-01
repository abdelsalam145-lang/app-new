import 'package:asemaa_elkoon/core/helper/backend_date_parser.dart';

final class OrderDetailsValueParser {
  static const BackendDateDisplayMode _dateDisplayMode =
      BackendDateDisplayMode.convertToLocal;

  const OrderDetailsValueParser._();

  static int? asInt(dynamic value) {
    if (value == null) return null;
    if (value is bool) return value ? 1 : 0;
    if (value is num) return value.toInt();
    if (value is String) {
      final trimmed = value.trim();
      if (trimmed.isEmpty) return null;
      return int.tryParse(trimmed);
    }
    return null;
  }

  static double? asDouble(dynamic value) {
    if (value == null) return null;
    if (value is num) return value.toDouble();
    if (value is String) {
      final trimmed = value.trim();
      if (trimmed.isEmpty) return null;
      return double.tryParse(trimmed);
    }
    return null;
  }

  static bool? asBool(dynamic value) {
    if (value is bool) return value;
    if (value is num) return value != 0;
    if (value is String) {
      final normalized = value.toLowerCase().trim();
      if (normalized == 'true' || normalized == '1') return true;
      if (normalized == 'false' || normalized == '0') return false;
    }
    return null;
  }

  static String? asString(dynamic value) => value?.toString();

  static String? nullableText(dynamic value) {
    final raw = value?.toString().trim() ?? '';
    return raw.isEmpty ? null : raw;
  }

  static DateTime? parseDate(dynamic raw) {
    return BackendDateParser.parseUtc(
      asString(raw),
      displayMode: _dateDisplayMode,
    );
  }

  static List<String> parseElevatorNumbers(dynamic value) {
    if (value is Iterable) {
      return value.expand(parseElevatorNumbers).toList(growable: false);
    }

    final singleValue = nullableText(value);
    if (singleValue == null) return const [];

    return singleValue
        .replaceAll('\r\n', '\n')
        .split(RegExp('[,\u060C\n]+'))
        .map((item) => item.trim())
        .where((item) => item.isNotEmpty)
        .toList(growable: false);
  }

  static bool hasMeaningfulValue(dynamic value) {
    if (value == null) return false;
    if (value is String) return value.trim().isNotEmpty;
    if (value is Iterable) return value.any(hasMeaningfulValue);
    if (value is Map) return value.isNotEmpty;
    return true;
  }

  static Map<String, dynamic> asMap(dynamic value) {
    if (value is Map<String, dynamic>) {
      return value;
    }
    if (value is Map) {
      return Map<String, dynamic>.from(value);
    }
    return const <String, dynamic>{};
  }
}
