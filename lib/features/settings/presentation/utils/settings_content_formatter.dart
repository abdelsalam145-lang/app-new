class SettingsContentFormatter {
  const SettingsContentFormatter._();

  static List<String> sectionsFrom(String rawContent) {
    final normalized = _normalize(rawContent);
    if (normalized.isEmpty) return const [];

    return normalized
        .split(RegExp(r'\n{2,}'))
        .map((section) => section.trim())
        .where((section) => section.isNotEmpty)
        .toList(growable: false);
  }

  static String _normalize(String value) {
    final withLineBreaks = value
        .replaceAll(RegExp(r'<br\s*/?>', caseSensitive: false), '\n')
        .replaceAll(
          RegExp(r'</p>|</div>|</section>|</article>', caseSensitive: false),
          '\n\n',
        )
        .replaceAll(RegExp(r'</li>|</h[1-6]>', caseSensitive: false), '\n')
        .replaceAll(RegExp(r'<li[^>]*>', caseSensitive: false), '- ')
        .replaceAll(RegExp(r'<[^>]+>'), ' ');

    return withLineBreaks
        .replaceAll('&nbsp;', ' ')
        .replaceAll('&amp;', '&')
        .replaceAll('&quot;', '"')
        .replaceAll('&#39;', "'")
        .replaceAll('&lt;', '<')
        .replaceAll('&gt;', '>')
        .replaceAll(RegExp(r'[ \t]+\n'), '\n')
        .replaceAll(RegExp(r'\n{3,}'), '\n\n')
        .replaceAll(RegExp(r'[ \t]{2,}'), ' ')
        .trim();
  }
}
