import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/features/order_details/presentation/widgets/order_details_section_card.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class NotesSection extends StatelessWidget {
  final String? notes;
  final String? description;
  final String? report;

  const NotesSection({super.key, this.notes, this.description, this.report});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final secondaryTextColor = CupertinoColors.systemGrey.resolveFrom(context);
    final noteText = notes?.trim() ?? '';
    final descriptionText = description?.trim() ?? '';
    final reportText = report?.trim() ?? '';
    final isEmpty =
        noteText.isEmpty && descriptionText.isEmpty && reportText.isEmpty;

    return OrderDetailsSectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (isEmpty)
            Text(
              loc.order_details_empty_notes,
              style: CustomFont.cairoMedium(
                fontSize: SizeConfig.h(14),
                color: secondaryTextColor,
              ),
            )
          else ...[
            if (descriptionText.isNotEmpty)
              _NotesBlock(label: loc.description, value: descriptionText),
            if (noteText.isNotEmpty && descriptionText.isNotEmpty)
              SizedBox(height: SizeConfig.h(12)),
            if (noteText.isNotEmpty)
              _NotesBlock(label: loc.additional_notes, value: noteText),
            if (reportText.isNotEmpty &&
                (descriptionText.isNotEmpty || noteText.isNotEmpty))
              SizedBox(height: SizeConfig.h(12)),
            if (reportText.isNotEmpty)
              _NotesBlock(label: loc.technician_report, value: reportText),
          ],
        ],
      ),
    );
  }
}

class _NotesBlock extends StatelessWidget {
  final String label;
  final String value;

  const _NotesBlock({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    final secondaryTextColor = CupertinoColors.systemGrey.resolveFrom(context);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(SizeConfig.w(14)),
      decoration: BoxDecoration(
        color: AppColors.backgroundColor,
        borderRadius: BorderRadius.circular(SizeConfig.w(14)),
        border: Border.all(color: AppColors.cardBorderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: CustomFont.cairoSemiBold(
              fontSize: SizeConfig.h(12),
              color: secondaryTextColor,
            ),
          ),
          SizedBox(height: SizeConfig.h(6)),
          Text(
            value,
            style: CustomFont.cairoMedium(
              fontSize: SizeConfig.h(14),
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}
