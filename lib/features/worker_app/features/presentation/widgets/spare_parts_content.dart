import 'package:asemaa_elkoon/features/worker_app/features/presentation/widgets/technician_multiline_text_field.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';

class SparePartsContent extends StatelessWidget {
  final String value;
  final ValueChanged<String> onChanged;

  const SparePartsContent({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return TechnicianMultilineTextField(
      value: value,
      hintText: loc.technician_spare_parts_hint,
      onChanged: onChanged,
    );
  }
}
