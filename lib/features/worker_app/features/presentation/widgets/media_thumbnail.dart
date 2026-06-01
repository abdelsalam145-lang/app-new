import 'dart:io';

import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/entities/technician_work_media.dart';
import 'package:flutter/material.dart';

class MediaThumbnail extends StatelessWidget {
  final TechnicianWorkMediaEntity file;
  final VoidCallback? onRemove;

  const MediaThumbnail({super.key, required this.file, this.onRemove});

  bool get _isVideo => file.type == TechnicianWorkMediaType.video;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _showPreview(context),
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(SizeConfig.w(8)),
            child: _isVideo
                ? Container(
                    width: SizeConfig.w(80),
                    height: SizeConfig.w(80),
                    color: AppColors.dividerColor,
                    child: Icon(
                      Icons.videocam,
                      color: AppColors.mutedTextColor,
                      size: SizeConfig.w(32),
                    ),
                  )
                : Image.file(
                    File(file.path),
                    width: SizeConfig.w(80),
                    height: SizeConfig.w(80),
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) => Container(
                      width: SizeConfig.w(80),
                      height: SizeConfig.w(80),
                      color: AppColors.dividerColor,
                      child: Icon(
                        Icons.broken_image,
                        color: AppColors.mutedTextColor,
                        size: SizeConfig.w(32),
                      ),
                    ),
                  ),
          ),
          if (onRemove != null)
            Positioned.directional(
              textDirection: Directionality.of(context),
              top: SizeConfig.w(4),
              end: SizeConfig.w(4),
              child: GestureDetector(
                onTap: onRemove,
                child: Container(
                  width: SizeConfig.w(20),
                  height: SizeConfig.w(20),
                  decoration: const BoxDecoration(
                    color: Colors.black54,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.close,
                    color: Colors.white,
                    size: SizeConfig.w(12),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  void _showPreview(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (_) => Dialog(
        backgroundColor: Colors.white,
        insetPadding: EdgeInsets.all(SizeConfig.w(20)),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(SizeConfig.w(10)),
          child: _isVideo
              ? _VideoPreview(file: file)
              : _ImagePreview(file: file),
        ),
      ),
    );
  }
}

class _ImagePreview extends StatelessWidget {
  final TechnicianWorkMediaEntity file;

  const _ImagePreview({required this.file});

  @override
  Widget build(BuildContext context) {
    return InteractiveViewer(
      minScale: 0.8,
      maxScale: 4,
      child: Image.file(
        File(file.path),
        fit: BoxFit.contain,
        errorBuilder: (_, _, _) => SizedBox(
          height: SizeConfig.h(240),
          child: const Center(child: Icon(Icons.broken_image_outlined)),
        ),
      ),
    );
  }
}

class _VideoPreview extends StatelessWidget {
  final TechnicianWorkMediaEntity file;

  const _VideoPreview({required this.file});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: SizeConfig.h(240),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.videocam,
            color: AppColors.primaryColor,
            size: SizeConfig.w(42),
          ),
          SizedBox(height: SizeConfig.h(12)),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: SizeConfig.w(20)),
            child: Text(
              file.fileName,
              textAlign: TextAlign.center,
              style: CustomFont.cairoSemiBold(
                fontSize: SizeConfig.h(14),
                color: AppColors.onSurfaceColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
