import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/features/auth/presentation/widgets/location_map_widget.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class FormLocationSection extends StatelessWidget {
  final LatLng? initialLocation;
  final String? initialAddress;
  final void Function(double lat, double lng, String address) onLocationPicked;

  const FormLocationSection({
    super.key,
    required this.initialLocation,
    required this.onLocationPicked,
    this.initialAddress,
  });

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          loc.location_label,
          style: CustomFont.cairoBold(fontSize: SizeConfig.h(14)),
        ),
        SizedBox(height: SizeConfig.h(8)),
        LocationMapWidget(
          initialLocation: initialLocation,
          initialAddress: initialAddress,
          pickedAddressBackgroundColor: Colors.white,
          onLocationPicked: onLocationPicked,
        ),
      ],
    );
  }
}
