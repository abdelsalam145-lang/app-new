import 'package:asemaa_elkoon/core/services/places/places_models.dart';

abstract class PlacesLookup {
  Future<List<PlacePrediction>> autocomplete(
    String query, {
    double? lat,
    double? lng,
  });

  Future<PlaceResult> getDetails(String placeId);
  Future<PlaceResult?> geocodeAddress(String address);
  Future<String> reverseGeocode(double lat, double lng);
}
