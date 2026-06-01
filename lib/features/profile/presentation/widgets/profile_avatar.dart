import 'dart:io';

import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/backend_image_url.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/core/widgets/app_remote_image.dart';
import 'package:flutter/material.dart';

class ProfileAvatar extends StatelessWidget {
  final String name;
  final String? imageUrl;
  final String? localImagePath;
  final double size;
  final VoidCallback? onTap;

  const ProfileAvatar({
    super.key,
    required this.name,
    this.imageUrl,
    this.localImagePath,
    this.size = 92,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final imageProvider = _imageProvider();

    final avatar = Container(
      width: SizeConfig.w(size),
      height: SizeConfig.w(size),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.95),
          width: 3,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryColor.withValues(alpha: 0.12),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: CircleAvatar(
        radius: SizeConfig.w(size / 2),
        backgroundColor: Colors.white,
        backgroundImage: imageProvider,
        child: imageProvider == null
            ? Text(
                _initial,
                style: CustomFont.cairoBold(
                  fontSize: SizeConfig.h(size * 0.28),
                  color: AppColors.primaryColor,
                ),
              )
            : null,
      ),
    );

    final stacked = Stack(
      clipBehavior: Clip.none,
      children: [
        avatar,
        if (onTap != null)
          PositionedDirectional(
            end: 0,
            bottom: 0,
            child: Container(
              width: SizeConfig.w(32),
              height: SizeConfig.w(32),
              decoration: BoxDecoration(
                color: AppColors.primaryColor,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 2),
              ),
              child: Icon(
                Icons.camera_alt_rounded,
                color: Colors.white,
                size: SizeConfig.w(16),
              ),
            ),
          ),
      ],
    );

    if (onTap == null) return stacked;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(SizeConfig.w(size)),
      child: stacked,
    );
  }

  String get _initial {
    final trimmed = name.trim();
    if (trimmed.isEmpty) return '?';
    return trimmed[0].toUpperCase();
  }

  ImageProvider<Object>? _imageProvider() {
    final localPath = localImagePath?.trim() ?? '';
    if (localPath.isNotEmpty) {
      return FileImage(File(localPath));
    }

    final resolvedUrl = resolveBackendImageUrl(imageUrl);
    if (resolvedUrl.isNotEmpty) {
      return appNetworkImageProvider(resolvedUrl);
    }

    return null;
  }
}
