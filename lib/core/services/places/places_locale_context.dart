import 'dart:ui' as ui;

import 'package:geocoding/geocoding.dart' as geocoding;

abstract interface class PlacesLocaleContext {
  String get languageCode;
  String? get regionCode;
  Future<void> configureDeviceGeocoderLocale();
}

class PlatformPlacesLocaleContext implements PlacesLocaleContext {
  const PlatformPlacesLocaleContext();

  @override
  String get languageCode {
    final languageCode = ui.PlatformDispatcher.instance.locale.languageCode
        .trim();
    return languageCode.isEmpty ? 'ar' : languageCode;
  }

  @override
  String? get regionCode {
    final countryCode = ui.PlatformDispatcher.instance.locale.countryCode
        ?.trim();
    if (countryCode == null || countryCode.isEmpty) return null;
    return countryCode.toLowerCase();
  }

  @override
  Future<void> configureDeviceGeocoderLocale() async {
    final locale = ui.PlatformDispatcher.instance.locale;
    final languageCode = locale.languageCode.trim();
    final countryCode = locale.countryCode?.trim() ?? '';
    if (languageCode.isEmpty) return;

    final localeIdentifier = countryCode.isEmpty
        ? languageCode
        : '${languageCode}_$countryCode';
    await geocoding.setLocaleIdentifier(localeIdentifier);
  }
}
