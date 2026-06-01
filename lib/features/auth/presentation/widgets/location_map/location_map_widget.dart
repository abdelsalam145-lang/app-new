import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/core/services/places_service.dart';
import 'package:asemaa_elkoon/features/auth/presentation/widgets/location_map/location_map_section.dart';
import 'package:asemaa_elkoon/features/auth/presentation/widgets/location_map/location_picked_chip.dart';
import 'package:asemaa_elkoon/features/auth/presentation/widgets/location_map/location_search_bar.dart';
import 'package:asemaa_elkoon/features/auth/presentation/widgets/location_map/location_suggestions_list.dart';
import 'package:asemaa_elkoon/features/location/domain/entities/picked_location.dart';
import 'package:asemaa_elkoon/features/location/presentation/cubit/location_cubit.dart';
import 'package:asemaa_elkoon/features/location/presentation/cubit/location_state.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class LocationMapWidget extends StatefulWidget {
  final void Function(double lat, double lng, String address) onLocationPicked;
  final LatLng? initialLocation;
  final String? initialAddress;
  final PlacesLookup? placesLookup;
  final Color pickedAddressBackgroundColor;

  const LocationMapWidget({
    super.key,
    required this.onLocationPicked,
    this.initialLocation,
    this.initialAddress,
    this.placesLookup,
    this.pickedAddressBackgroundColor = AppColors.babyblue,
  });

  @override
  State<LocationMapWidget> createState() => _LocationMapWidgetState();
}

class _LocationMapWidgetState extends State<LocationMapWidget> {
  static const LatLng _defaultCenter = LatLng(21.3891, 39.8579);

  late final LocationCubit _cubit;
  GoogleMapController? _mapController;
  LatLng? _markerPosition;
  String _pickedAddress = '';

  final _searchController = TextEditingController();
  final _searchFocus = FocusNode();

  @override
  void initState() {
    super.initState();
    final seed =
        (widget.initialLocation != null && widget.initialAddress != null)
        ? PickedLocation(
            lat: widget.initialLocation!.latitude,
            lng: widget.initialLocation!.longitude,
            address: widget.initialAddress!,
          )
        : null;
    _cubit = LocationCubit(
      widget.placesLookup ?? PlacesService(),
      initial: seed,
    );
    _markerPosition = widget.initialLocation;
    _pickedAddress = widget.initialAddress?.trim() ?? '';
  }

  @override
  void dispose() {
    _cubit.close();
    _searchController.dispose();
    _searchFocus.dispose();
    _mapController?.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(covariant LocationMapWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    final didLocationChange =
        oldWidget.initialLocation?.latitude !=
            widget.initialLocation?.latitude ||
        oldWidget.initialLocation?.longitude !=
            widget.initialLocation?.longitude;
    final didAddressChange = oldWidget.initialAddress != widget.initialAddress;

    if (!didLocationChange && !didAddressChange) return;

    _markerPosition = widget.initialLocation;
    _pickedAddress = widget.initialAddress?.trim() ?? '';

    if (_markerPosition != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted || _markerPosition == null) return;
        _animateTo(_markerPosition!);
      });
    }
  }

  void _animateTo(LatLng latLng) {
    _mapController?.animateCamera(CameraUpdate.newLatLngZoom(latLng, 15));
  }

  void _handleMapCreated(GoogleMapController controller) {
    _mapController = controller;
    final target = _markerPosition;
    if (target == null) return;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _animateTo(target);
    });
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return BlocConsumer<LocationCubit, LocationState>(
      bloc: _cubit,
      listener: (context, state) {
        if (state is LocationPicked) {
          final latLng = LatLng(state.location.lat, state.location.lng);
          setState(() {
            _markerPosition = latLng;
            _pickedAddress = state.location.address.trim();
          });
          _animateTo(latLng);
          widget.onLocationPicked(
            state.location.lat,
            state.location.lng,
            state.location.address,
          );
        }
      },
      builder: (context, state) {
        final isLoadingDetails =
            state is LocationResolvingPlace || state is LocationGettingGps;
        final showSuggestions =
            state is LocationSearching || state is LocationSuggestionsLoaded;
        final suggestions = state is LocationSuggestionsLoaded
            ? state.suggestions
            : <PlacePrediction>[];
        final pickedAddress = _pickedAddress;

        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            LocationSearchBar(
              controller: _searchController,
              focusNode: _searchFocus,
              hint: loc.search_location_hint,
              isSearching: state is LocationSearching,
              onChanged: _cubit.searchChanged,
              onClear: () {
                _searchController.clear();
                _cubit.clearSuggestions();
              },
            ),
            SizedBox(height: SizeConfig.h(8)),
            Stack(
              children: [
                LocationMapSection(
                  center: _markerPosition ?? _defaultCenter,
                  markerPosition: _markerPosition,
                  isLoading: isLoadingDetails,
                  isGettingGps: state is LocationGettingGps,
                  myLocationLabel: loc.set_current_location,
                  onMapCreated: _handleMapCreated,
                  onTap: (latlng) =>
                      _cubit.pickFromMap(latlng.latitude, latlng.longitude),
                  onCameraMove: (pos) => _cubit.updateMapCenter(
                    pos.target.latitude,
                    pos.target.longitude,
                  ),
                  onMyLocation: _cubit.useCurrentLocation,
                ),
                if (showSuggestions)
                  LocationSuggestionsList(
                    isLoading: state is LocationSearching,
                    suggestions: suggestions,
                    onSelect: (s) {
                      _searchController.clear();
                      _searchFocus.unfocus();
                      _cubit.selectSuggestion(s);
                    },
                  ),
              ],
            ),
            if (pickedAddress.isNotEmpty) ...[
              SizedBox(height: SizeConfig.h(8)),
              LocationPickedChip(
                address: pickedAddress,
                label: loc.selected_location_label,
                changeLabel: loc.change_location,
                backgroundColor: widget.pickedAddressBackgroundColor,
                onClear: () {
                  _cubit.clearPick();
                  setState(() {
                    _markerPosition = null;
                    _pickedAddress = '';
                  });
                },
              ),
            ],
          ],
        );
      },
    );
  }
}
