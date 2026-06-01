import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/features/order_details/presentation/widgets/notes_section.dart';
import 'package:asemaa_elkoon/features/order_details/presentation/widgets/order_details_section_title.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';

class OrderDetailsNotesPanel extends StatelessWidget {
  final String? notes;
  final String? description;
  final String? report;

  const OrderDetailsNotesPanel({
    super.key,
    required this.notes,
    required this.description,
    required this.report,
  });

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        OrderDetailsSectionTitle(title: loc.order_details_notes),
        SizedBox(height: SizeConfig.h(10)),
        NotesSection(notes: notes, description: description, report: report),
      ],
    );
  }
}
