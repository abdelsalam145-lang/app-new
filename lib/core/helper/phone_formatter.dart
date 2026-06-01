abstract final class PhoneFormatter {
  static const String _saudiCountryCode = '966';

  /// Strips country code and non-digit characters, returning the local number
  /// the backend expects (e.g. "+966555555555" → "555555555").
  static String? normalize(String? phoneNumber) {
    if (phoneNumber == null || phoneNumber.trim().isEmpty) return null;
    final digits = phoneNumber.replaceAll(RegExp(r'[^0-9]'), '');
    return _toLocalDigits(digits);
  }

  /// Returns a human-readable phone number with spaces between digit groups.
  /// Saudi mobiles → '+966 5XX XXX XXX'. Falls back to E.164-style for others.
  static String display(String phoneNumber) {
    final trimmed = phoneNumber.trim();
    if (trimmed.isEmpty) return '';

    final digits = trimmed.replaceAll(RegExp(r'[^0-9]'), '');
    if (digits.isEmpty) return trimmed;

    final String e164;
    if (trimmed.startsWith('+')) {
      e164 = '+$digits';
    } else if (digits.startsWith('00') && digits.length > 2) {
      e164 = '+${digits.substring(2)}';
    } else if (digits.startsWith(_saudiCountryCode)) {
      e164 = '+$digits';
    } else {
      final localDigits = _toLocalDigits(digits);
      if (_isSaudiLocalNumber(localDigits)) {
        e164 = '+$_saudiCountryCode$localDigits';
      } else {
        return trimmed;
      }
    }

    return _withGaps(e164);
  }

  /// Inserts spaces into an E.164-style string for readability.
  /// +966XXXXXXXXX (13 chars) → '+966 5XX XXX XXX'
  /// Other lengths          → '+CC XXXXXXXXX' (space after country code only)
  static String _withGaps(String e164) {
    if (!e164.startsWith('+')) return e164;
    final body = e164.substring(1); // strip leading +

    // Saudi mobile: 966 + 9 digits = 12 body chars
    if (body.startsWith(_saudiCountryCode) && body.length == 12) {
      final local = body.substring(3); // 9 digits
      return '+$_saudiCountryCode '
          '${local.substring(0, 3)} '
          '${local.substring(3, 6)} '
          '${local.substring(6)}';
    }

    // Generic: space after a 1–3 digit country code (heuristic: first non-zero
    // digit group up to 3 chars), leave the rest ungrouped.
    final ccEnd = body.length >= 3 ? 3 : body.length;
    return '+${body.substring(0, ccEnd)} ${body.substring(ccEnd)}';
  }

  static String _toLocalDigits(String digits) {
    if (digits.startsWith('00966')) return digits.substring(5);
    if (digits.startsWith('966')) return digits.substring(3);
    if (digits.startsWith('05')) return digits.substring(1);
    if (digits.startsWith('0')) return digits.substring(1);
    return digits;
  }

  static bool _isSaudiLocalNumber(String digits) {
    return RegExp(r'^5\d{8}$').hasMatch(digits);
  }
}
