final class MapCoordinateUtils {
  const MapCoordinateUtils._();

  // The backend uses 0 values as the missing-coordinate sentinel.
  static bool hasUsableCoordinates(double? lat, double? lng) {
    if (lat == null || lng == null) return false;
    if (!lat.isFinite || !lng.isFinite) return false;
    if (lat == 0.0 || lng == 0.0) return false;
    if (lat < -90 || lat > 90) return false;
    if (lng < -180 || lng > 180) return false;
    return true;
  }

  static bool looksLikeCoordinateText(String? value) {
    final normalized = (value ?? '').trim().replaceAll('\u060C', ',');
    if (normalized.isEmpty) return false;

    return RegExp(
      r'^-?\d+(?:\.\d+)?\s*,\s*-?\d+(?:\.\d+)?$',
    ).hasMatch(normalized);
  }

  static String? normalizedAddress(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) return null;
    if (looksLikeCoordinateText(trimmed)) return null;
    return trimmed;
  }

  static String? coordinateQuery(double? lat, double? lng) {
    if (!hasUsableCoordinates(lat, lng)) return null;
    return '${_formatCoordinate(lat!)},${_formatCoordinate(lng!)}';
  }

  static String _formatCoordinate(double value) {
    final fixed = value.toStringAsFixed(6);
    return fixed
        .replaceFirst(RegExp(r'([.]\d*?)0+$'), r'$1')
        .replaceFirst(RegExp(r'\.$'), '');
  }
}
