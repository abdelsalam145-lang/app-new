import 'package:asemaa_elkoon/core/services/places_service.dart';
import 'package:asemaa_elkoon/features/location/domain/entities/picked_location.dart';

sealed class LocationState {
  const LocationState();
}

class LocationInitial extends LocationState {
  const LocationInitial();
}

class LocationSearching extends LocationState {
  const LocationSearching();
}

class LocationSuggestionsLoaded extends LocationState {
  final List<PlacePrediction> suggestions;
  const LocationSuggestionsLoaded(this.suggestions);
}

class LocationResolvingPlace extends LocationState {
  const LocationResolvingPlace();
}

class LocationGettingGps extends LocationState {
  const LocationGettingGps();
}

class LocationPicked extends LocationState {
  final PickedLocation location;
  const LocationPicked(this.location);
}

class LocationPermissionDenied extends LocationState {
  const LocationPermissionDenied();
}

class LocationError extends LocationState {
  final String message;
  const LocationError(this.message);
}
