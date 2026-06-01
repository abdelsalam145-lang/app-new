import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/entities/technician_media_pick_source.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/widgets/media_source_tile.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';

class MediaPickerSourceSheet extends StatelessWidget {
  final ValueChanged<TechnicianMediaPickSource> onSelected;

  const MediaPickerSourceSheet({super.key, required this.onSelected});

  static Future<void> show(
    BuildContext context, {
    required ValueChanged<TechnicianMediaPickSource> onSelected,
  }) {
    return showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(SizeConfig.w(20)),
        ),
      ),
      builder: (sheetContext) => MediaPickerSourceSheet(
        onSelected: (source) {
          Navigator.pop(sheetContext);
          onSelected(source);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: SizeConfig.w(20),
          vertical: SizeConfig.h(16),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: SizeConfig.w(40),
              height: SizeConfig.h(4),
              decoration: BoxDecoration(
                color: AppColors.dividerColor,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            SizedBox(height: SizeConfig.h(16)),
            MediaSourceTile(
              icon: Icons.camera_alt_outlined,
              label: loc.technician_camera_photo,
              onTap: () => onSelected(TechnicianMediaPickSource.cameraPhoto),
            ),
            SizedBox(height: SizeConfig.h(8)),
            MediaSourceTile(
              icon: Icons.videocam_outlined,
              label: loc.technician_camera_video,
              onTap: () => onSelected(TechnicianMediaPickSource.cameraVideo),
            ),
            SizedBox(height: SizeConfig.h(8)),
            MediaSourceTile(
              icon: Icons.photo_library_outlined,
              label: loc.technician_gallery,
              onTap: () => onSelected(TechnicianMediaPickSource.gallery),
            ),
            SizedBox(height: SizeConfig.h(8)),
          ],
        ),
      ),
    );
  }
}
