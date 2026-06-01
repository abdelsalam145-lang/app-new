import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';

enum SettingsContentType {
  termsOfUse,
  privacyPolicy;

  String title(AppLocalizations loc) {
    switch (this) {
      case SettingsContentType.termsOfUse:
        return loc.terms_and_conditions;
      case SettingsContentType.privacyPolicy:
        return loc.settings_privacy_policy;
    }
  }

  IconData get icon {
    switch (this) {
      case SettingsContentType.termsOfUse:
        return Icons.description_outlined;
      case SettingsContentType.privacyPolicy:
        return Icons.shield_outlined;
    }
  }
}
