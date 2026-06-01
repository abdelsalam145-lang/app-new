import 'dart:async';

import 'package:asemaa_elkoon/core/error/app_error_messages.dart';
import 'package:asemaa_elkoon/core/services/places_service.dart';
import 'package:asemaa_elkoon/features/location/domain/entities/picked_location.dart';
import 'package:asemaa_elkoon/features/location/presentation/cubit/location_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';

class LocationCubit extends Cubit<LocationState> {
  final PlacesLookup _lookup;
  Timer? _debounce;
  double? _mapLat;
  double? _mapLng;

  LocationCubit(this._lookup, {PickedLocation? initial})
    : super(
        initial != null ? LocationPicked(initial) : const LocationInitial(),
      );

  void updateMapCenter(double lat, double lng) {
    _mapLat = lat;
    _mapLng = lng;
  }

  void searchChanged(String query) {
    _debounce?.cancel();
    final q = query.trim();
    if (q.length < 2) {
      emit(const LocationInitial());
      return;
    }
    emit(const LocationSearching());
    _debounce = Timer(
      const Duration(milliseconds: 350),
      () => _fetchSuggestions(q),
    );
  }

  Future<void> _fetchSuggestions(String query) async {
    final results = await _lookup.autocomplete(
      query,
      lat: _mapLat,
      lng: _mapLng,
    );
    if (!isClosed) emit(LocationSuggestionsLoaded(results));
  }

  Future<void> selectSuggestion(PlacePrediction suggestion) async {
    emit(const LocationResolvingPlace());
    try {
      PickedLocation location;
      if (suggestion.hasCoordinates) {
        location = PickedLocation(
          lat: suggestion.lat!,
          lng: suggestion.lng!,
          address: suggestion.description,
        );
      } else {
        final result = await _lookup.getDetails(suggestion.placeId);
        location = PickedLocation(
          lat: result.lat,
          lng: result.lng,
          address: result.address,
        );
      }
      emit(LocationPicked(location));
    } catch (_) {
      emit(
        LocationError(
          AppErrorMessages.resolve(AppErrorMessageKey.locationResolve),
        ),
      );
    }
  }

  Future<void> pickFromMap(double lat, double lng) async {
    emit(const LocationResolvingPlace());
    try {
      final address = await _lookup.reverseGeocode(lat, lng);
      emit(
        LocationPicked(PickedLocation(lat: lat, lng: lng, address: address)),
      );
    } catch (_) {
      emit(LocationPicked(PickedLocation(lat: lat, lng: lng, address: '')));
    }
  }

  Future<void> useCurrentLocation() async {
    emit(const LocationGettingGps());
    try {
      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.deniedForever ||
          permission == LocationPermission.denied) {
        emit(const LocationPermissionDenied());
        return;
      }
      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
        ),
      );
      final address = await _lookup.reverseGeocode(
        position.latitude,
        position.longitude,
      );
      emit(
        LocationPicked(
          PickedLocation(
            lat: position.latitude,
            lng: position.longitude,
            address: address,
          ),
        ),
      );
    } catch (_) {
      emit(
        LocationError(
          AppErrorMessages.resolve(AppErrorMessageKey.locationCurrent),
        ),
      );
    }
  }

  void clearSuggestions() => emit(const LocationInitial());
  void clearPick() => emit(const LocationInitial());

  @override
  Future<void> close() {
    _debounce?.cancel();
    return super.close();
  }
}
