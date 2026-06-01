import 'package:asemaa_elkoon/features/settings/presentation/models/settings_content_type.dart';
import 'package:asemaa_elkoon/features/settings/presentation/screens/settings_content_screen.dart';
import 'package:flutter/material.dart';

void openSettingsContentScreen(
  BuildContext context, {
  required SettingsContentType type,
}) {
  Navigator.of(
    context,
  ).push(MaterialPageRoute(builder: (_) => SettingsContentScreen(type: type)));
}
