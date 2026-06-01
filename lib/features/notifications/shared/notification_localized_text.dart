class NotificationLocalizedText {
  const NotificationLocalizedText._();

  static String resolve(
    Map<String, dynamic> data,
    String key, {
    required String localeCode,
    String? fallback,
  }) {
    final normalizedLocale = _normalizeLocale(localeCode);
    final localized = _pickLocalized(data, key, normalizedLocale);
    if (localized.isNotEmpty) return localized;

    final trimmedFallback = fallback?.trim();
    if (trimmedFallback == null || trimmedFallback.isEmpty) {
      return '';
    }

    return trimmedFallback;
  }

  static String _pickLocalized(
    Map<String, dynamic> data,
    String key,
    String localeCode,
  ) {
    final alternateLocale = localeCode == 'ar' ? 'en' : 'ar';
    final keys = _candidateKeysFor(key);
    final candidates = [
      for (final candidateKey in keys)
        data['${candidateKey}_$localeCode']?.toString().trim(),
      for (final candidateKey in keys) data[candidateKey]?.toString().trim(),
      for (final candidateKey in keys)
        data['${candidateKey}_$alternateLocale']?.toString().trim(),
    ];

    return candidates.firstWhere(
          (value) => value != null && value.isNotEmpty,
          orElse: () => '',
        ) ??
        '';
  }

  static List<String> _candidateKeysFor(String key) {
    switch (key) {
      case 'title':
        return const ['title', 'subject', 'notification_title'];
      case 'message':
        return const [
          'message',
          'body',
          'notification_body',
          'text',
          'subtitle',
        ];
      default:
        return [key];
    }
  }

  static String _normalizeLocale(String localeCode) {
    final raw = localeCode.trim();
    if (raw.isEmpty) return 'ar';

    final normalized = raw.replaceAll('-', '_').split('_').first.toLowerCase();

    if (normalized == 'en') return 'en';
    if (normalized == 'ar') return 'ar';
    return normalized;
  }
}
