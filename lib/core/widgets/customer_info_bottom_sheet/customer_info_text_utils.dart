class CustomerInfoTextUtils {
  const CustomerInfoTextUtils._();

  static bool hasText(String? value) => value?.trim().isNotEmpty ?? false;

  static String? firstNonEmpty(Iterable<String?> values) {
    for (final value in values) {
      final trimmed = value?.trim();
      if (trimmed?.isNotEmpty ?? false) {
        return trimmed;
      }
    }
    return null;
  }
}
