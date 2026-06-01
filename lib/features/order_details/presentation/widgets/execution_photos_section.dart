import 'dart:math' as math;

import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/backend_image_url.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/features/order_details/domain/entities/order_media_entity.dart';
import 'package:asemaa_elkoon/features/order_details/presentation/widgets/execution_photos/execution_media_tile.dart';
import 'package:asemaa_elkoon/features/order_details/presentation/widgets/order_details_section_card.dart';
import 'package:asemaa_elkoon/features/order_details/presentation/widgets/order_details_section_title.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/cupertino.dart';

class ExecutionPhotosSection extends StatelessWidget {
  final List<OrderMediaEntity> beforeMedia;
  final List<OrderMediaEntity> afterMedia;

  const ExecutionPhotosSection({
    super.key,
    required this.beforeMedia,
    required this.afterMedia,
  });

  static bool hasVisibleMedia({
    required List<OrderMediaEntity> beforeMedia,
    required List<OrderMediaEntity> afterMedia,
  }) {
    return _sanitizeMedia(beforeMedia).isNotEmpty ||
        _sanitizeMedia(afterMedia).isNotEmpty;
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final visibleBeforeMedia = _sanitizeMedia(beforeMedia);
    final visibleAfterMedia = _sanitizeMedia(afterMedia);

    if (visibleBeforeMedia.isEmpty && visibleAfterMedia.isEmpty) {
      return const SizedBox.shrink();
    }

    return OrderDetailsSectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          OrderDetailsSectionTitle(title: loc.order_details_execution_photos),
          if (visibleBeforeMedia.isNotEmpty) ...[
            SizedBox(height: SizeConfig.h(18)),
            _MediaGroup(
              label: loc.order_details_before,
              mediaItems: visibleBeforeMedia,
            ),
          ],
          if (visibleBeforeMedia.isNotEmpty && visibleAfterMedia.isNotEmpty)
            SizedBox(height: SizeConfig.h(14)),
          if (visibleAfterMedia.isNotEmpty) ...[
            if (visibleBeforeMedia.isEmpty) SizedBox(height: SizeConfig.h(18)),
            _MediaGroup(
              label: loc.order_details_after,
              mediaItems: visibleAfterMedia,
            ),
          ],
        ],
      ),
    );
  }
}

List<OrderMediaEntity> _sanitizeMedia(List<OrderMediaEntity> values) {
  final uniqueMedia = <String, OrderMediaEntity>{};
  for (final value in values) {
    final resolvedUrl = resolveBackendImageUrl(value.url);
    if (resolvedUrl.isEmpty) continue;
    uniqueMedia.putIfAbsent(
      resolvedUrl,
      () => value.copyWith(url: resolvedUrl),
    );
  }
  return uniqueMedia.values.toList(growable: false);
}

class _MediaGroup extends StatelessWidget {
  final String label;
  final List<OrderMediaEntity> mediaItems;

  const _MediaGroup({required this.label, required this.mediaItems});

  @override
  Widget build(BuildContext context) {
    final labelColor = CupertinoColors.systemGrey.resolveFrom(context);
    final gridCount = mediaItems.length == 1 ? 1 : 2;
    final thumbnailTarget = _thumbnailDecodeSize(
      context,
      singleTile: mediaItems.length == 1,
    );

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(SizeConfig.w(14)),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(SizeConfig.w(20)),
        border: Border.all(color: AppColors.cardBorderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  label,
                  style: CustomFont.cairoSemiBold(
                    fontSize: SizeConfig.h(13),
                    color: labelColor,
                  ),
                ),
              ),
              _MediaCountBadge(count: mediaItems.length),
            ],
          ),
          SizedBox(height: SizeConfig.h(12)),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: mediaItems.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: gridCount,
              mainAxisSpacing: SizeConfig.h(10),
              crossAxisSpacing: SizeConfig.w(10),
              childAspectRatio: mediaItems.length == 1 ? 1.45 : 1.0,
            ),
            itemBuilder: (context, index) => ExecutionMediaTile(
              media: mediaItems[index],
              thumbnailDecodeWidth: thumbnailTarget.width,
              thumbnailDecodeHeight: thumbnailTarget.height,
            ),
          ),
        ],
      ),
    );
  }

  _DecodeTarget _thumbnailDecodeSize(
    BuildContext context, {
    required bool singleTile,
  }) {
    final mediaQuery = MediaQuery.of(context);
    final scale = mediaQuery.devicePixelRatio;
    final cardWidth =
        mediaQuery.size.width -
        SizeConfig.w(40) -
        SizeConfig.w(28) -
        SizeConfig.w(28);
    final tileWidth = singleTile
        ? cardWidth
        : ((cardWidth - SizeConfig.w(10)) / 2);
    final tileHeight = singleTile ? tileWidth / 1.45 : tileWidth;

    return _DecodeTarget(
      width: math.max(1, (tileWidth * scale).round()),
      height: math.max(1, (tileHeight * scale).round()),
    );
  }
}

class _MediaCountBadge extends StatelessWidget {
  final int count;

  const _MediaCountBadge({required this.count});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: SizeConfig.w(10),
        vertical: SizeConfig.h(6),
      ),
      decoration: BoxDecoration(
        color: AppColors.babyblue,
        borderRadius: BorderRadius.circular(SizeConfig.w(999)),
      ),
      child: Text(
        '$count',
        style: CustomFont.cairoBold(
          fontSize: SizeConfig.h(11),
          color: AppColors.primaryColor,
        ),
      ),
    );
  }
}

class _DecodeTarget {
  final int width;
  final int height;

  const _DecodeTarget({required this.width, required this.height});
}
