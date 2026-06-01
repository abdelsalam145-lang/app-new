import 'package:asemaa_elkoon/core/constants/custom_images.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/entities/technician_media_pick_source.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/entities/technician_work_media.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/widgets/media_picker_add_card.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/widgets/media_picker_busy_overlay.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/widgets/media_picker_source_sheet.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/widgets/media_picker_thumbnail_strip.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';

class MediaPickerSection extends StatelessWidget {
  final List<TechnicianWorkMediaEntity> files;
  final Future<void> Function(TechnicianMediaPickSource source) onPickRequested;
  final Future<void> Function(TechnicianWorkMediaEntity) onRemove;
  final String? illustrationPath;
  final bool readOnly;
  final bool isBusy;

  const MediaPickerSection({
    super.key,
    required this.files,
    required this.onPickRequested,
    required this.onRemove,
    this.illustrationPath,
    this.readOnly = false,
    this.isBusy = false,
  });

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final illustrationPath =
        this.illustrationPath ?? Images.orderProgressAssigned;
    final content = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (!readOnly)
          MediaPickerAddCard(
            onTap: isBusy
                ? () {}
                : () => MediaPickerSourceSheet.show(
                    context,
                    onSelected: onPickRequested,
                  ),
            illustrationPath: illustrationPath,
            label: loc.technician_pick_media,
          ),
        if (files.isNotEmpty) ...[
          SizedBox(height: SizeConfig.h(14)),
          MediaPickerThumbnailStrip(
            files: files,
            readOnly: readOnly || isBusy,
            onRemoveAt: (index) => onRemove(files[index]),
          ),
        ],
      ],
    );

    if (!isBusy) return content;

    return Stack(
      alignment: Alignment.center,
      children: [
        Opacity(opacity: 0.58, child: content),
        const MediaPickerBusyOverlay(),
      ],
    );
  }
}
