import 'package:asemaa_elkoon/features/widgets/custom_text_field.dart';
import 'package:flutter/material.dart';
import '../../../../../core/helper/size_helper.dart';
import '../../../../../core/validators/field_validator.dart';
import '../../../../../l10n/generated/app_localizations.dart';
import 'section_header.dart';

class RequestDetailsSection extends StatelessWidget {
  final TextEditingController descriptionController;
  final TextEditingController notesController;

  const RequestDetailsSection({
    super.key,
    required this.descriptionController,
    required this.notesController,
  });

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          title: loc.request_details,
          subtitle: loc.request_details_subtitle,
        ),
        SizedBox(height: SizeConfig.h(16)),
        AppTextField(
          title: loc.description,
          hint: loc.enter_description,
          controller: descriptionController,
          maxLines: 4,
          validator: FieldValidator.required(message: loc.validation_required),
        ),
        SizedBox(height: SizeConfig.h(16)),
        AppTextField(
          title: loc.additional_notes,
          hint: loc.enter_notes,
          controller: notesController,
          maxLines: 3,
        ),
      ],
    );
  }
}
