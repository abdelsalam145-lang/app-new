import 'package:asemaa_elkoon/core/services/places/places_address_formatter.dart';
import 'package:asemaa_elkoon/core/services/places/places_locale_context.dart';
import 'package:asemaa_elkoon/core/services/places/places_models.dart';
import 'package:dio/dio.dart';

abstract interface class PlacesGoogleDataSource {
  Future<List<PlacePrediction>> autocomplete(
    String query, {
    double? lat,
    double? lng,
  });

  Future<PlaceResult> getDetails(String placeId);
  Future<String?> reverseGeocode(double lat, double lng);
}

class GooglePlacesDataSource implements PlacesGoogleDataSource {
  static const String _base = 'https://maps.googleapis.com/maps/api';
  static const String _saudiCountryComponent = 'country:sa';

  GooglePlacesDataSource({
    required Dio dio,
    required String apiKey,
    required PlacesLocaleContext localeContext,
    required PlacesAddressFormatter addressFormatter,
  }) : _dio = dio,
       _apiKey = apiKey,
       _localeContext = localeContext,
       _addressFormatter = addressFormatter;

  final Dio _dio;
  final String _apiKey;
  final PlacesLocaleContext _localeContext;
  final PlacesAddressFormatter _addressFormatter;

  @override
  Future<List<PlacePrediction>> autocomplete(
    String query, {
    double? lat,
    double? lng,
  }) async {
    try {
      if (_apiKey.isEmpty) return [];

      final queryParameters = <String, dynamic>{
        'input': query,
        'key': _apiKey,
        'language': _localeContext.languageCode,
        'components': _saudiCountryComponent,
      };
      if (lat != null && lng != null) {
        queryParameters['location'] = '$lat,$lng';
        queryParameters['radius'] = '50000';
      }

      final response = await _dio.get(
        '$_base/place/autocomplete/json',
        queryParameters: queryParameters,
      );

      final body = _asMap(response.data);
      final status = body['status'] as String? ?? '';
      if (status != 'OK') return [];

      final list = body['predictions'] as List<dynamic>? ?? const [];
      return list
          .whereType<Map>()
          .map((prediction) {
            final structured =
                prediction['structured_formatting'] as Map<dynamic, dynamic>?;
            return PlacePrediction(
              placeId: prediction['place_id'] as String? ?? '',
              description: prediction['description'] as String? ?? '',
              mainText: structured?['main_text'] as String? ?? '',
              secondaryText: structured?['secondary_text'] as String? ?? '',
            );
          })
          .where((prediction) => prediction.placeId.isNotEmpty)
          .toList(growable: false);
    } on DioException {
      return [];
    } catch (_) {
      return [];
    }
  }

  @override
  Future<PlaceResult> getDetails(String placeId) async {
    if (_apiKey.isEmpty) {
      throw StateError('Google Places key is not configured');
    }

    final response = await _dio.get(
      '$_base/place/details/json',
      queryParameters: {
        'place_id': placeId,
        'fields': 'geometry,formatted_address',
        'key': _apiKey,
        'language': _localeContext.languageCode,
      },
    );

    final body = _asMap(response.data);
    final status = body['status'] as String? ?? '';
    if (status != 'OK') {
      throw StateError('Google Places details request failed');
    }

    final result = _asMap(body['result']);
    final geometry = _asMap(result['geometry']);
    final location = _asMap(geometry['location']);
    final formattedAddress = result['formatted_address'] as String? ?? '';
    final cleanedAddress = _addressFormatter.cleanGoogleFormattedAddress(
      formattedAddress,
    );

    return PlaceResult(
      lat: (location['lat'] as num).toDouble(),
      lng: (location['lng'] as num).toDouble(),
      address: cleanedAddress.isNotEmpty ? cleanedAddress : formattedAddress,
    );
  }

  @override
  Future<String?> reverseGeocode(double lat, double lng) async {
    if (_apiKey.isEmpty) return null;

    try {
      final queryParameters = <String, dynamic>{
        'latlng': '$lat,$lng',
        'key': _apiKey,
        'language': _localeContext.languageCode,
      };
      final regionCode = _localeContext.regionCode;
      if (regionCode != null) {
        queryParameters['region'] = regionCode;
      }

      final response = await _dio.get(
        '$_base/geocode/json',
        queryParameters: queryParameters,
      );

      final body = _asMap(response.data);
      final status = body['status'] as String? ?? '';
      if (status != 'OK') return null;

      final results = body['results'] as List<dynamic>? ?? const [];
      if (results.isEmpty) return null;

      final first = results.first;
      if (first is! Map) return null;

      final address = _addressFormatter.formatGoogleGeocodeResult(
        Map<String, dynamic>.from(first),
      );
      return address.isEmpty ? null : address;
    } on DioException {
      return null;
    } catch (_) {
      return null;
    }
  }

  Map<String, dynamic> _asMap(dynamic value) {
    if (value is Map<String, dynamic>) return value;
    if (value is Map) return Map<String, dynamic>.from(value);
    return const {};
  }
}
