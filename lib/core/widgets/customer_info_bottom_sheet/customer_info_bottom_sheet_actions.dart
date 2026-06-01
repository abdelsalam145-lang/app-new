import 'package:asemaa_elkoon/core/helper/google_maps_launcher.dart';
import 'package:asemaa_elkoon/core/widgets/snack_bar/app_snack_bar.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

class CustomerInfoBottomSheetActions {
  const CustomerInfoBottomSheetActions._();

  static Future<void> call(String number) async {
    final uri = Uri(scheme: 'tel', path: number.trim());
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  static void copy(BuildContext context, String value) {
    Clipboard.setData(ClipboardData(text: value));
    AppSnackBar.info(
      context,
      AppLocalizations.of(context)!.copied_to_clipboard,
      title: null,
    );
  }

  static Future<void> openMap({
    required double? lat,
    required double? lng,
    required String? address,
  }) {
    return GoogleMapsLauncher.open(lat: lat, lng: lng, address: address);
  }
}
