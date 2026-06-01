import 'package:asemaa_elkoon/core/services/places/device_geocoder_data_source.dart';
import 'package:asemaa_elkoon/core/services/places/google_places_data_source.dart';
import 'package:asemaa_elkoon/core/services/places_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('PlacesService', () {
    test(
      'falls back to device autocomplete when google returns no results',
      () async {
        final googleDataSource = _FakeGoogleDataSource(
          autocompleteResults: const [],
        );
        final deviceDataSource = _FakeDeviceDataSource(
          autocompleteResults: const [
            PlacePrediction(
              placeId: 'device:1',
              description: 'Device result',
              lat: 21.5,
              lng: 39.2,
            ),
          ],
        );

        final service = PlacesService(
          googleDataSource: googleDataSource,
          deviceGeocoderDataSource: deviceDataSource,
        );

        final results = await service.autocomplete('  test query  ');

        expect(results, hasLength(1));
        expect(results.single.description, 'Device result');
        expect(googleDataSource.autocompleteQueries, ['test query']);
        expect(deviceDataSource.autocompleteQueries, ['test query']);
      },
    );

    test('caches successful google reverse geocode results', () async {
      final googleDataSource = _FakeGoogleDataSource(
        reverseGeocodeResult: 'Google address',
      );
      final deviceDataSource = _FakeDeviceDataSource(
        reverseGeocodeResult: 'Device address',
      );

      final service = PlacesService(
        googleDataSource: googleDataSource,
        deviceGeocoderDataSource: deviceDataSource,
      );

      final first = await service.reverseGeocode(21.1234567, 39.1234567);
      final second = await service.reverseGeocode(21.1234567, 39.1234567);

      expect(first, 'Google address');
      expect(second, 'Google address');
      expect(googleDataSource.reverseGeocodeCallCount, 1);
      expect(deviceDataSource.reverseGeocodeCallCount, 0);
    });

    test(
      'falls back to device reverse geocode when google cannot resolve',
      () async {
        final googleDataSource = _FakeGoogleDataSource(
          reverseGeocodeResult: null,
        );
        final deviceDataSource = _FakeDeviceDataSource(
          reverseGeocodeResult: 'Device address',
        );

        final service = PlacesService(
          googleDataSource: googleDataSource,
          deviceGeocoderDataSource: deviceDataSource,
        );

        final result = await service.reverseGeocode(21.0, 39.0);

        expect(result, 'Device address');
        expect(googleDataSource.reverseGeocodeCallCount, 1);
        expect(deviceDataSource.reverseGeocodeCallCount, 1);
      },
    );
  });
}

class _FakeGoogleDataSource implements PlacesGoogleDataSource {
  _FakeGoogleDataSource({
    this.autocompleteResults = const [],
    this.reverseGeocodeResult,
  });

  final List<PlacePrediction> autocompleteResults;
  final String? reverseGeocodeResult;

  final List<String> autocompleteQueries = <String>[];
  int reverseGeocodeCallCount = 0;

  @override
  Future<List<PlacePrediction>> autocomplete(
    String query, {
    double? lat,
    double? lng,
  }) async {
    autocompleteQueries.add(query);
    return autocompleteResults;
  }

  @override
  Future<PlaceResult> getDetails(String placeId) async {
    return const PlaceResult(lat: 0, lng: 0, address: '');
  }

  @override
  Future<String?> reverseGeocode(double lat, double lng) async {
    reverseGeocodeCallCount += 1;
    return reverseGeocodeResult;
  }
}

class _FakeDeviceDataSource implements PlacesDeviceGeocoderDataSource {
  _FakeDeviceDataSource({
    this.autocompleteResults = const [],
    this.reverseGeocodeResult = '',
  });

  final List<PlacePrediction> autocompleteResults;
  final String reverseGeocodeResult;

  final List<String> autocompleteQueries = <String>[];
  int reverseGeocodeCallCount = 0;

  @override
  Future<List<PlacePrediction>> autocomplete(String query) async {
    autocompleteQueries.add(query);
    return autocompleteResults;
  }

  @override
  Future<PlaceResult?> geocodeAddress(String address) async {
    return null;
  }

  @override
  Future<String> reverseGeocode(double lat, double lng) async {
    reverseGeocodeCallCount += 1;
    return reverseGeocodeResult;
  }
}
