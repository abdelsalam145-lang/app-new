import 'package:asemaa_elkoon/core/constants/google_maps_config.dart';
import 'package:asemaa_elkoon/core/services/places/device_geocoder_data_source.dart';
import 'package:asemaa_elkoon/core/services/places/google_places_data_source.dart';
import 'package:asemaa_elkoon/core/services/places/places_address_formatter.dart';
import 'package:asemaa_elkoon/core/services/places/places_locale_context.dart';
import 'package:asemaa_elkoon/core/services/places/places_lookup.dart';
import 'package:asemaa_elkoon/core/services/places/places_models.dart';
import 'package:asemaa_elkoon/core/services/places/places_reverse_geocode_cache.dart';
import 'package:dio/dio.dart';

export 'places/places_lookup.dart';
export 'places/places_models.dart';

class PlacesService implements PlacesLookup {
  factory PlacesService({
    Dio? dio,
    PlacesLocaleContext? localeContext,
    PlacesAddressFormatter? addressFormatter,
    PlacesGoogleDataSource? googleDataSource,
    PlacesDeviceGeocoderDataSource? deviceGeocoderDataSource,
    PlacesReverseGeocodeCache? reverseGeocodeCache,
  }) {
    final resolvedLocaleContext =
        localeContext ?? const PlatformPlacesLocaleContext();
    final resolvedAddressFormatter =
        addressFormatter ?? PlacesAddressFormatter(resolvedLocaleContext);
    final resolvedDio = dio ?? Dio();

    return PlacesService._(
      googleDataSource:
          googleDataSource ??
          GooglePlacesDataSource(
            dio: resolvedDio,
            apiKey: GoogleMapsConfig.placesApiKey,
            localeContext: resolvedLocaleContext,
            addressFormatter: resolvedAddressFormatter,
          ),
      deviceGeocoderDataSource:
          deviceGeocoderDataSource ??
          DeviceGeocoderDataSource(
            localeContext: resolvedLocaleContext,
            addressFormatter: resolvedAddressFormatter,
          ),
      reverseGeocodeCache: reverseGeocodeCache ?? PlacesReverseGeocodeCache(),
    );
  }

  PlacesService._({
    required PlacesGoogleDataSource googleDataSource,
    required PlacesDeviceGeocoderDataSource deviceGeocoderDataSource,
    required PlacesReverseGeocodeCache reverseGeocodeCache,
  }) : _googleDataSource = googleDataSource,
       _deviceGeocoderDataSource = deviceGeocoderDataSource,
       _reverseGeocodeCache = reverseGeocodeCache;

  final PlacesGoogleDataSource _googleDataSource;
  final PlacesDeviceGeocoderDataSource _deviceGeocoderDataSource;
  final PlacesReverseGeocodeCache _reverseGeocodeCache;

  @override
  Future<List<PlacePrediction>> autocomplete(
    String query, {
    double? lat,
    double? lng,
  }) async {
    final trimmedQuery = query.trim();
    if (trimmedQuery.isEmpty) return [];

    final googleResults = await _googleDataSource.autocomplete(
      trimmedQuery,
      lat: lat,
      lng: lng,
    );
    if (googleResults.isNotEmpty) return googleResults;

    return _deviceGeocoderDataSource.autocomplete(trimmedQuery);
  }

  @override
  Future<PlaceResult> getDetails(String placeId) {
    return _googleDataSource.getDetails(placeId);
  }

  @override
  Future<PlaceResult?> geocodeAddress(String address) {
    return _deviceGeocoderDataSource.geocodeAddress(address);
  }

  @override
  Future<String> reverseGeocode(double lat, double lng) async {
    final cachedAddress = _reverseGeocodeCache.read(lat, lng);
    if (cachedAddress != null) return cachedAddress;

    final googleAddress = await _googleDataSource.reverseGeocode(lat, lng);
    if (googleAddress != null && googleAddress.isNotEmpty) {
      _reverseGeocodeCache.write(lat, lng, googleAddress);
      return googleAddress;
    }

    final deviceAddress = await _deviceGeocoderDataSource.reverseGeocode(
      lat,
      lng,
    );
    _reverseGeocodeCache.write(lat, lng, deviceAddress);
    return deviceAddress;
  }
}
