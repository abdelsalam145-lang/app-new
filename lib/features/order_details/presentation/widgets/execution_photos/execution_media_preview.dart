import 'dart:math' as math;

import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/features/order_details/presentation/widgets/execution_photos/execution_network_image.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class ExecutionImagePreviewDialog extends StatelessWidget {
  final String url;

  const ExecutionImagePreviewDialog({super.key, required this.url});

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final scale = mediaQuery.devicePixelRatio;
    final maxWidth = math.max(1, (mediaQuery.size.width * scale * 1.8).round());
    final maxHeight = math.max(
      1,
      (mediaQuery.size.height * scale * 1.8).round(),
    );

    return Dialog(
      backgroundColor: Colors.black,
      insetPadding: EdgeInsets.all(SizeConfig.w(12)),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(SizeConfig.w(22)),
        child: Stack(
          children: [
            ColoredBox(
              color: Colors.black,
              child: Center(
                child: InteractiveViewer(
                  minScale: 0.8,
                  maxScale: 4,
                  child: ExecutionNetworkImage(
                    url: url,
                    fit: BoxFit.contain,
                    cacheWidth: maxWidth,
                    cacheHeight: maxHeight,
                  ),
                ),
              ),
            ),
            PositionedDirectional(
              top: SizeConfig.h(12),
              end: SizeConfig.w(12),
              child: _PreviewCloseButton(
                onTap: () => Navigator.of(context).pop(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ExecutionVideoPreviewDialog extends StatefulWidget {
  final String url;

  const ExecutionVideoPreviewDialog({super.key, required this.url});

  @override
  State<ExecutionVideoPreviewDialog> createState() =>
      _ExecutionVideoPreviewDialogState();
}

class _ExecutionVideoPreviewDialogState
    extends State<ExecutionVideoPreviewDialog> {
  VideoPlayerController? _controller;
  Future<void>? _initializeFuture;
  Object? _loadError;

  @override
  void initState() {
    super.initState();
    _createController();
  }

  @override
  void dispose() {
    final controller = _controller;
    _controller = null;
    controller?.dispose();
    super.dispose();
  }

  Future<void> _createController() async {
    final uri = Uri.tryParse(widget.url);
    if (uri == null) {
      if (!mounted) return;
      setState(() => _loadError = const FormatException('Invalid video URL'));
      return;
    }

    final previousController = _controller;
    final controller = VideoPlayerController.networkUrl(uri);

    setState(() {
      _loadError = null;
      _controller = controller;
      _initializeFuture = _initializeController(controller);
    });

    await previousController?.dispose();
  }

  Future<void> _initializeController(VideoPlayerController controller) async {
    try {
      await controller.initialize();
      await controller.setLooping(true);
      await controller.play();
      if (!mounted || !identical(_controller, controller)) return;
      setState(() {});
    } catch (error) {
      if (!mounted || !identical(_controller, controller)) return;
      setState(() => _loadError = error);
    }
  }

  void _togglePlayback() {
    final controller = _controller;
    if (controller == null || !controller.value.isInitialized) return;
    if (controller.value.isPlaying) {
      controller.pause();
    } else {
      controller.play();
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final controller = _controller;

    return Dialog(
      backgroundColor: Colors.black,
      insetPadding: EdgeInsets.all(SizeConfig.w(12)),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(SizeConfig.w(22)),
        child: Stack(
          children: [
            ColoredBox(
              color: Colors.black,
              child: SizedBox(
                width: double.infinity,
                child: FutureBuilder<void>(
                  future: _initializeFuture,
                  builder: (context, snapshot) {
                    if (_loadError != null || controller == null) {
                      return _VideoPreviewErrorState(
                        onRetry: _createController,
                      );
                    }
                    if (!controller.value.isInitialized) {
                      return const _VideoPreviewLoadingState();
                    }
                    return _VideoPreviewContent(
                      controller: controller,
                      onTogglePlayback: _togglePlayback,
                    );
                  },
                ),
              ),
            ),
            PositionedDirectional(
              top: SizeConfig.h(12),
              end: SizeConfig.w(12),
              child: _PreviewCloseButton(
                onTap: () => Navigator.of(context).pop(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _VideoPreviewContent extends StatelessWidget {
  final VideoPlayerController controller;
  final VoidCallback onTogglePlayback;

  const _VideoPreviewContent({
    required this.controller,
    required this.onTogglePlayback,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        final value = controller.value;
        final aspectRatio = value.aspectRatio > 0 ? value.aspectRatio : 16 / 9;

        return Stack(
          alignment: Alignment.center,
          children: [
            Center(
              child: AspectRatio(
                aspectRatio: aspectRatio,
                child: VideoPlayer(controller),
              ),
            ),
            Positioned.fill(
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: onTogglePlayback,
                  child: AnimatedOpacity(
                    opacity: value.isPlaying ? 0 : 1,
                    duration: const Duration(milliseconds: 180),
                    child: Center(
                      child: Container(
                        width: SizeConfig.w(64),
                        height: SizeConfig.w(64),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.46),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.play_arrow_rounded,
                          color: Colors.white,
                          size: SizeConfig.w(34),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            PositionedDirectional(
              start: SizeConfig.w(14),
              end: SizeConfig.w(14),
              bottom: SizeConfig.h(14),
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: SizeConfig.w(10),
                  vertical: SizeConfig.h(8),
                ),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.58),
                  borderRadius: BorderRadius.circular(SizeConfig.w(999)),
                ),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: onTogglePlayback,
                      visualDensity: VisualDensity.compact,
                      icon: Icon(
                        value.isPlaying
                            ? Icons.pause_rounded
                            : Icons.play_arrow_rounded,
                        color: Colors.white,
                      ),
                    ),
                    Expanded(
                      child: VideoProgressIndicator(
                        controller,
                        allowScrubbing: true,
                        colors: const VideoProgressColors(
                          playedColor: Colors.white,
                          bufferedColor: Color(0x99FFFFFF),
                          backgroundColor: Color(0x55FFFFFF),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _VideoPreviewLoadingState extends StatelessWidget {
  const _VideoPreviewLoadingState();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: SizeConfig.w(28),
        height: SizeConfig.w(28),
        child: const CircularProgressIndicator(
          strokeWidth: 2.4,
          color: Colors.white,
        ),
      ),
    );
  }
}

class _VideoPreviewErrorState extends StatelessWidget {
  final Future<void> Function() onRetry;

  const _VideoPreviewErrorState({required this.onRetry});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return Center(
      child: Padding(
        padding: EdgeInsets.all(SizeConfig.w(20)),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.videocam_off_rounded,
              size: SizeConfig.w(32),
              color: Colors.white,
            ),
            SizedBox(height: SizeConfig.h(12)),
            Text(
              loc.error_title,
              textAlign: TextAlign.center,
              style: CustomFont.cairoSemiBold(
                fontSize: SizeConfig.h(13),
                color: Colors.white,
              ),
            ),
            SizedBox(height: SizeConfig.h(12)),
            OutlinedButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh_rounded),
              label: Text(loc.error_retry),
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.white,
                side: const BorderSide(color: Color(0x55FFFFFF)),
                padding: EdgeInsets.symmetric(
                  horizontal: SizeConfig.w(14),
                  vertical: SizeConfig.h(10),
                ),
                textStyle: CustomFont.cairoSemiBold(
                  fontSize: SizeConfig.h(12),
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PreviewCloseButton extends StatelessWidget {
  final VoidCallback onTap;

  const _PreviewCloseButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.black.withValues(alpha: 0.55),
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.all(SizeConfig.w(10)),
          child: Icon(
            Icons.close_rounded,
            color: Colors.white,
            size: SizeConfig.w(18),
          ),
        ),
      ),
    );
  }
}
