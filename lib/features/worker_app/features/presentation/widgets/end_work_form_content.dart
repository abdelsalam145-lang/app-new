import 'package:asemaa_elkoon/core/constants/custom_images.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/entities/technician_media_pick_source.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/entities/technician_end_work_outcome.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/entities/technician_work_media.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/cubit/technician_work_form_state.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/widgets/end_work_status_section.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/widgets/incomplete_reason_content.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/widgets/media_picker_section.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/widgets/spare_parts_content.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/widgets/technician_form_section_card.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/widgets/technician_report_field.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';

class EndWorkFormContent extends StatelessWidget {
  final TechnicianWorkFormState state;
  final Future<void> Function(TechnicianMediaPickSource source)
  onMediaPickRequested;
  final Future<void> Function(TechnicianWorkMediaEntity) onMediaRemoved;
  final ValueChanged<TechnicianEndWorkOutcome> onOutcomeChanged;
  final ValueChanged<String> onReportChanged;
  final ValueChanged<String> onReasonChanged;
  final ValueChanged<String> onSparePartsChanged;
  final bool isMediaSubmitting;

  const EndWorkFormContent({
    super.key,
    required this.state,
    required this.onMediaPickRequested,
    required this.onMediaRemoved,
    required this.onOutcomeChanged,
    required this.onReportChanged,
    required this.onReasonChanged,
    required this.onSparePartsChanged,
    this.isMediaSubmitting = false,
  });

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TechnicianFormSectionCard(
          title: loc.technician_after_photos_title,
          iconPath: Images.orderProgressCompleted,
          child: MediaPickerSection(
            files: state.mediaFiles,
            onPickRequested: onMediaPickRequested,
            onRemove: onMediaRemoved,
            illustrationPath: Images.orderProgressCompleted,
            isBusy: isMediaSubmitting,
          ),
        ),
        SizedBox(height: SizeConfig.h(14)),
        TechnicianFormSectionCard(
          title: loc.technician_order_status_label,
          iconPath: Images.orderProgressInProgress,
          child: EndWorkStatusSection(
            selectedOutcome: state.outcome,
            onChanged: onOutcomeChanged,
          ),
        ),
        if (state.outcome != null) ...[
          SizedBox(height: SizeConfig.h(14)),
          if (state.requiresReport)
            TechnicianFormSectionCard(
              title: loc.technician_technical_report,
              iconPath: Images.edit,
              child: TechnicianReportField(
                value: state.report,
                onChanged: onReportChanged,
                isRequired: true,
              ),
            )
          else if (state.requiresReason)
            TechnicianFormSectionCard(
              title: loc.technician_incomplete_reason_title,
              iconPath: Images.error,
              child: IncompleteReasonContent(
                value: state.reason,
                onChanged: onReasonChanged,
              ),
            )
          else
            TechnicianFormSectionCard(
              title: loc.technician_spare_parts_title,
              iconPath: Images.spareParts,
              child: SparePartsContent(
                value: state.spareParts,
                onChanged: onSparePartsChanged,
              ),
            ),
        ],
      ],
    );
  }
}
