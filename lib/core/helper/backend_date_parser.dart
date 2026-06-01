import 'package:flutter/foundation.dart';

enum BackendDateDisplayMode { preserveUtc, convertToLocal }

class BackendDateParser {
  const BackendDateParser._();

  static DateTime? parseUtc(
    String? raw, {
    BackendDateDisplayMode displayMode = BackendDateDisplayMode.preserveUtc,
  }) {
    if (raw == null || raw.trim().isEmpty) return null;

    try {
      var formatted = raw.trim().replaceAll(' ', 'T');

      if (!_hasExplicitTimezone(formatted)) {
        formatted = '${formatted}Z';
      }

      final parsed = DateTime.tryParse(formatted);
      if (parsed == null) return null;

      switch (displayMode) {
        case BackendDateDisplayMode.preserveUtc:
          return parsed.isUtc ? parsed : parsed.toUtc();
        case BackendDateDisplayMode.convertToLocal:
          return parsed.toLocal();
      }
    } catch (error) {
      debugPrint('BackendDateParser error: $error');
      return null;
    }
  }

  static bool _hasExplicitTimezone(String value) {
    return value.endsWith('Z') || RegExp(r'([+-]\d{2}:\d{2})$').hasMatch(value);
  }
}
