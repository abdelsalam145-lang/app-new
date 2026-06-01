class GoogleMapsConfig {
  GoogleMapsConfig._();

  /// Injected at build time via --dart-define or --dart-define-from-file.
  /// Android SDK key is injected natively through local.properties -> build.gradle -> AndroidManifest.
  /// iOS SDK key is injected natively through GoogleMapsKeys.xcconfig -> Info.plist -> AppDelegate.
  static const String placesApiKey = String.fromEnvironment(
    'GOOGLE_MAPS_PLACES_API_KEY',
  );
}
