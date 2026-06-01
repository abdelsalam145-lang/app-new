import 'package:cached_network_image/cached_network_image.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/features/order_details/domain/entities/order_media_entity.dart';
import 'package:asemaa_elkoon/features/order_details/presentation/widgets/execution_photos/execution_media_preview.dart';
import 'package:asemaa_elkoon/features/order_details/presentation/widgets/execution_photos/execution_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ExecutionMediaTile extends StatefulWidget {
  final OrderMediaEntity media;
  final int thumbnailDecodeWidth;
  final int thumbnailDecodeHeight;

  const ExecutionMediaTile({
    super.key,
    required this.media,
    required this.thumbnailDecodeWidth,
    required this.thumbnailDecodeHeight,
  });

  @override
  State<ExecutionMediaTile> createState() => _ExecutionMediaTileState();
}

class _ExecutionMediaTileState extends State<ExecutionMediaTile> {
  bool _hasFailedImage = false;
  int _reloadAttempt = 0;

  bool get _isVideo => widget.media.isVideo;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(SizeConfig.w(18)),
      onTap: _hasFailedImage ? null : () => _handleTap(context),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(SizeConfig.w(18)),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: Colors.grey.shade100,
            border: Border.all(color: AppColors.cardBorderColor),
            borderRadius: BorderRadius.circular(SizeConfig.w(18)),
          ),
          child: Stack(
            fit: StackFit.expand,
            children: [
              if (_isVideo)
                _VideoMediaCard(url: widget.media.url)
              else if (_hasFailedImage)
                ExecutionMediaErrorCard(onRetry: _retryImageLoad)
              else
                ExecutionNetworkImage(
                  key: ValueKey(
                    'execution-image-${widget.media.url}-$_reloadAttempt',
                  ),
                  url: widget.media.url,
                  fit: BoxFit.cover,
                  cacheWidth: widget.thumbnailDecodeWidth,
                  cacheHeight: widget.thumbnailDecodeHeight,
                  hideOnError: true,
                  onLoadError: _handleImageLoadError,
                ),
              if (!_hasFailedImage) ...[
                PositionedDirectional(
                  top: SizeConfig.h(10),
                  end: SizeConfig.w(10),
                  child: _MediaTypeBadge(isVideo: _isVideo),
                ),
                PositionedDirectional(
                  bottom: SizeConfig.h(10),
                  end: SizeConfig.w(10),
                  child: Container(
                    width: SizeConfig.w(30),
                    height: SizeConfig.w(30),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.42),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      _isVideo
                          ? Icons.play_arrow_rounded
                          : Icons.open_in_full_rounded,
                      color: Colors.white,
                      size: SizeConfig.w(16),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _handleTap(BuildContext context) async {
    if (!context.mounted) return;
    await showDialog<void>(
      context: context,
      builder: (_) => _isVideo
          ? ExecutionVideoPreviewDialog(url: widget.media.url)
          : ExecutionImagePreviewDialog(url: widget.media.url),
    );
  }

  void _handleImageLoadError() {
    if (_hasFailedImage) return;
    setState(() => _hasFailedImage = true);
  }

  Future<void> _retryImageLoad() async {
    await CachedNetworkImageProvider(widget.media.url).evict();
    if (!mounted) return;
    setState(() {
      _hasFailedImage = false;
      _reloadAttempt++;
    });
  }
}

class _MediaTypeBadge extends StatelessWidget {
  final bool isVideo;

  const _MediaTypeBadge({required this.isVideo});

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.58),
        borderRadius: BorderRadius.circular(SizeConfig.w(999)),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: SizeConfig.w(8),
          vertical: SizeConfig.h(6),
        ),
        child: Icon(
          isVideo ? Icons.play_arrow_rounded : CupertinoIcons.photo,
          color: Colors.white,
          size: SizeConfig.w(16),
        ),
      ),
    );
  }
}

class _VideoMediaCard extends StatelessWidget {
  final String url;

  const _VideoMediaCard({required this.url});

  @override
  Widget build(BuildContext context) {
    final displayName = Uri.tryParse(url)?.pathSegments.last ?? url;

    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF182032), Color(0xFF27354F)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      padding: EdgeInsets.all(SizeConfig.w(14)),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.play_circle_fill_rounded,
            color: Colors.white.withValues(alpha: 0.96),
            size: SizeConfig.w(42),
          ),
          SizedBox(height: SizeConfig.h(10)),
          Text(
            displayName,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: CustomFont.cairoMedium(
              fontSize: SizeConfig.h(11),
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}
