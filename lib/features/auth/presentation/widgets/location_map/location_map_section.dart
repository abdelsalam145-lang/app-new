import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class LocationMapSection extends StatelessWidget {
  final LatLng center;
  final LatLng? markerPosition;
  final bool isLoading;
  final bool isGettingGps;
  final String myLocationLabel;
  final void Function(GoogleMapController) onMapCreated;
  final void Function(LatLng) onTap;
  final void Function(CameraPosition) onCameraMove;
  final VoidCallback onMyLocation;

  const LocationMapSection({
    super.key,
    required this.center,
    required this.markerPosition,
    required this.isLoading,
    required this.isGettingGps,
    required this.myLocationLabel,
    required this.onMapCreated,
    required this.onTap,
    required this.onCameraMove,
    required this.onMyLocation,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(SizeConfig.w(16)),
      child: SizedBox(
        height: SizeConfig.h(220),
        child: Stack(
          children: [
            GoogleMap(
              initialCameraPosition: CameraPosition(target: center, zoom: 12),
              onMapCreated: onMapCreated,
              myLocationEnabled: false,
              myLocationButtonEnabled: false,
              zoomControlsEnabled: false,
              markers: markerPosition != null
                  ? {
                      Marker(
                        markerId: const MarkerId('picked'),
                        position: markerPosition!,
                      ),
                    }
                  : {},
              onTap: onTap,
              onCameraMove: onCameraMove,
            ),
            if (isLoading)
              Container(
                color: Colors.black.withValues(alpha: 0.22),
                child: const Center(
                  child: CircularProgressIndicator(color: Colors.white),
                ),
              ),
            Positioned(
              bottom: SizeConfig.h(12),
              right: SizeConfig.w(12),
              child: LocationGpsButton(
                isLoading: isGettingGps,
                label: myLocationLabel,
                onTap: onMyLocation,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class LocationGpsButton extends StatelessWidget {
  final bool isLoading;
  final String label;
  final VoidCallback onTap;

  const LocationGpsButton({
    super.key,
    required this.isLoading,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: isLoading ? null : onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: SizeConfig.w(12),
          vertical: SizeConfig.h(8),
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(SizeConfig.w(20)),
          boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4)],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            isLoading
                ? SizedBox(
                    width: SizeConfig.w(16),
                    height: SizeConfig.w(16),
                    child: const CircularProgressIndicator(
                      strokeWidth: 2,
                      color: AppColors.primaryColor,
                    ),
                  )
                : Icon(
                    Icons.my_location,
                    color: AppColors.primaryColor,
                    size: SizeConfig.h(18),
                  ),
            SizedBox(width: SizeConfig.w(6)),
            Text(
              label,
              style: CustomFont.cairoRegular(
                fontSize: SizeConfig.h(13),
                color: Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
