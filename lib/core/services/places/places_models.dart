class PlacePrediction {
  final String placeId;
  final String description;
  final String mainText;
  final String secondaryText;
  final double? lat;
  final double? lng;

  const PlacePrediction({
    required this.placeId,
    required this.description,
    this.mainText = '',
    this.secondaryText = '',
    this.lat,
    this.lng,
  });

  bool get hasCoordinates => lat != null && lng != null;
}

class PlaceResult {
  final double lat;
  final double lng;
  final String address;

  const PlaceResult({
    required this.lat,
    required this.lng,
    required this.address,
  });
}
