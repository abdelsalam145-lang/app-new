import 'package:asemaa_elkoon/features/service_request/domain/entities/elevator_number_sanitizer.dart';

final class ElevatorValueParser {
  const ElevatorValueParser._();

  static int? asInt(dynamic value) {
    if (value == null) return null;
    if (value is int) return value;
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

  static bool asBool(dynamic value) {
    if (value == null) return false;
    if (value is bool) return value;
    if (value is num) return value != 0;
    if (value is String) {
      final normalized = value.trim().toLowerCase();
      return normalized == '1' || normalized == 'true';
    }
    return false;
  }

  static String? nullableText(dynamic value) {
    final trimmed = value?.toString().trim() ?? '';
    return trimmed.isEmpty ? null : trimmed;
  }

  static List<String> parseElevatorNumbers(dynamic value) {
    if (value is Iterable) {
      return ElevatorNumberSanitizer.sanitize(
        value.expand(parseElevatorNumbers),
      );
    }

    final singleValue = nullableText(value);
    if (singleValue == null) return const [];

    return ElevatorNumberSanitizer.fromRaw(singleValue);
  }

  static DateTime? parseDate(dynamic raw) {
    final value = nullableText(raw);
    if (value == null) return null;
    return DateTime.tryParse(value);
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
