import 'package:asemaa_elkoon/features/worker_app/features/presentation/widgets/technician_multiline_text_field.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';

/// Simple free-text reason field used when the technician marks the order
/// as not complete. The API expects plain text, so we do not present
/// predefined radio-button choices here.
class IncompleteReasonContent extends StatefulWidget {
  final String value;
  final ValueChanged<String> onChanged;

  const IncompleteReasonContent({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  State<IncompleteReasonContent> createState() =>
      _IncompleteReasonContentState();
}

class _IncompleteReasonContentState extends State<IncompleteReasonContent> {
  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return TechnicianMultilineTextField(
      value: widget.value,
      hintText: loc.technician_reason_other_hint,
      onChanged: widget.onChanged,
    );
  }
}
