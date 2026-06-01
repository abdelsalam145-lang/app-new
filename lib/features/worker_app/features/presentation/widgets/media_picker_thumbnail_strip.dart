import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/entities/technician_work_media.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/widgets/media_thumbnail.dart';
import 'package:flutter/material.dart';

class MediaPickerThumbnailStrip extends StatelessWidget {
  final List<TechnicianWorkMediaEntity> files;
  final Future<void> Function(int index) onRemoveAt;
  final bool readOnly;

  const MediaPickerThumbnailStrip({
    super.key,
    required this.files,
    required this.onRemoveAt,
    this.readOnly = false,
  });

  @override
  Widget build(BuildContext context) {
    if (files.isEmpty) return const SizedBox.shrink();

    return SizedBox(
      height: SizeConfig.w(88),
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: files.length,
        separatorBuilder: (context, index) => SizedBox(width: SizeConfig.w(10)),
        itemBuilder: (context, index) => MediaThumbnail(
          file: files[index],
          onRemove: readOnly ? null : () => onRemoveAt(index),
        ),
      ),
    );
  }
}
