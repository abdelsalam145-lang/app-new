final class ElevatorNumberSanitizer {
  const ElevatorNumberSanitizer._();

  static List<String> sanitize(Iterable<String> values) {
    return values
        .map((value) => value.trim())
        .where((value) => value.isNotEmpty)
        .toList(growable: false);
  }

  static List<String> fromRaw(String? rawValue) {
    final normalized = (rawValue ?? '').replaceAll('\r\n', '\n');
    return sanitize(normalized.split(RegExp('[,\u060C\n]+')));
  }
}
