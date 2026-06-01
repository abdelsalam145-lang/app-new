import 'package:asemaa_elkoon/core/constants/custom_images.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/entities/technician_media_pick_source.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/entities/technician_work_media.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/cubit/technician_work_form_state.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/widgets/media_picker_section.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/widgets/technician_form_section_card.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';

class StartWorkFormContent extends StatelessWidget {
  final TechnicianWorkFormState state;
  final Future<void> Function(TechnicianMediaPickSource source)
  onMediaPickRequested;
  final Future<void> Function(TechnicianWorkMediaEntity) onMediaRemoved;

  final bool readOnly;
  final bool isMediaSubmitting;

  const StartWorkFormContent({
    super.key,
    required this.state,
    required this.onMediaPickRequested,
    required this.onMediaRemoved,
    this.readOnly = false,
    this.isMediaSubmitting = false,
  });

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return TechnicianFormSectionCard(
      title: loc.technician_before_photos_title,
      iconPath: Images.orderProgressAssigned,
      child: MediaPickerSection(
        files: state.mediaFiles,
        onPickRequested: onMediaPickRequested,
        onRemove: onMediaRemoved,
        illustrationPath: Images.orderProgressAssigned,
        readOnly: readOnly,
        isBusy: isMediaSubmitting,
      ),
    );
  }
}
