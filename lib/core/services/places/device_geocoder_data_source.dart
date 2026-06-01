import 'package:asemaa_elkoon/core/services/places/places_address_formatter.dart';
import 'package:asemaa_elkoon/core/services/places/places_locale_context.dart';
import 'package:asemaa_elkoon/core/services/places/places_models.dart';
import 'package:geocoding/geocoding.dart' as geocoding;

abstract interface class PlacesDeviceGeocoderDataSource {
  Future<List<PlacePrediction>> autocomplete(String query);
  Future<PlaceResult?> geocodeAddress(String address);
  Future<String> reverseGeocode(double lat, double lng);
}

class DeviceGeocoderDataSource implements PlacesDeviceGeocoderDataSource {
  DeviceGeocoderDataSource({
    required PlacesLocaleContext localeContext,
    required PlacesAddressFormatter addressFormatter,
  }) : _localeContext = localeContext,
       _addressFormatter = addressFormatter;

  final PlacesLocaleContext _localeContext;
  final PlacesAddressFormatter _addressFormatter;

  @override
  Future<List<PlacePrediction>> autocomplete(String query) async {
    try {
      await _localeContext.configureDeviceGeocoderLocale();

      final results = await geocoding.locationFromAddress(query);
      if (results.isEmpty) return [];

      final first = results.first;
      final lat = first.latitude;
      final lng = first.longitude;
      if (lat.isNaN || lng.isNaN) return [];

      final address = await reverseGeocode(lat, lng);
      final description = address.isNotEmpty ? address : query;
      return [
        PlacePrediction(
          placeId: 'device:${_coordinatesCacheKey(lat, lng)}',
          description: description,
          lat: lat,
          lng: lng,
        ),
      ];
    } on geocoding.NoResultFoundException {
      return [];
    } catch (_) {
      return [];
    }
  }

  @override
  Future<PlaceResult?> geocodeAddress(String address) async {
    try {
      await _localeContext.configureDeviceGeocoderLocale();

      final results = await geocoding.locationFromAddress(address);
      if (results.isEmpty) return null;

      final first = results.first;
      final lat = first.latitude;
      final lng = first.longitude;
      if (lat.isNaN || lng.isNaN) return null;

      final formattedAddress = await reverseGeocode(lat, lng);

      return PlaceResult(
        lat: lat,
        lng: lng,
        address: formattedAddress.isNotEmpty ? formattedAddress : address,
      );
    } on geocoding.NoResultFoundException {
      return null;
    } catch (_) {
      return null;
    }
  }

  @override
  Future<String> reverseGeocode(double lat, double lng) async {
    try {
      await _localeContext.configureDeviceGeocoderLocale();

      final results = await geocoding.placemarkFromCoordinates(lat, lng);
      if (results.isEmpty) return '';

      return _addressFormatter.formatPlacemark(results.first);
    } on geocoding.NoResultFoundException {
      return '';
    } catch (_) {
      return '';
    }
  }

  String _coordinatesCacheKey(double lat, double lng) =>
      '${lat.toStringAsFixed(6)},${lng.toStringAsFixed(6)}';
}
