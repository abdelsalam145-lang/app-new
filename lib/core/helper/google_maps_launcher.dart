import 'package:asemaa_elkoon/core/helper/map_coordinate_utils.dart';
import 'package:url_launcher/url_launcher.dart';

class GoogleMapsLauncher {
  const GoogleMapsLauncher._();

  static Future<bool> open({double? lat, double? lng, String? address}) async {
    final uri = _buildUri(lat: lat, lng: lng, address: address);
    if (uri == null) return false;

    for (final mode in const [
      LaunchMode.externalNonBrowserApplication,
      LaunchMode.externalApplication,
    ]) {
      try {
        if (await launchUrl(uri, mode: mode)) {
          return true;
        }
      } catch (_) {
        // Keep trying fallbacks until we exhaust all launch modes.
      }
    }

    return false;
  }

  static Uri? _buildUri({double? lat, double? lng, String? address}) {
    final query =
        MapCoordinateUtils.normalizedAddress(address) ??
        MapCoordinateUtils.coordinateQuery(lat, lng);
    if (query == null) return null;

    return Uri.https('www.google.com', '/maps/search/', {
      'api': '1',
      'query': query,
    });
  }
}
