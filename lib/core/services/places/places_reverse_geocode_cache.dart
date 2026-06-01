class PlacesReverseGeocodeCache {
  PlacesReverseGeocodeCache({Map<String, String>? cache})
    : _cache = cache ?? <String, String>{};

  final Map<String, String> _cache;

  String? read(double lat, double lng) {
    final cachedAddress = _cache[_cacheKey(lat, lng)];
    if (cachedAddress == null || cachedAddress.isEmpty) return null;
    return cachedAddress;
  }

  void write(double lat, double lng, String address) {
    final normalizedAddress = address.trim();
    if (normalizedAddress.isEmpty) return;
    _cache[_cacheKey(lat, lng)] = normalizedAddress;
  }

  String _cacheKey(double lat, double lng) =>
      '${lat.toStringAsFixed(6)},${lng.toStringAsFixed(6)}';
}
