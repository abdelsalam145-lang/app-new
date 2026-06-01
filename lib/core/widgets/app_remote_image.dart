import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

bool appRemoteImageIsSvg(String imageUrl) {
  final normalizedUrl = imageUrl.trim();
  if (normalizedUrl.isEmpty) return false;

  final uri = Uri.tryParse(normalizedUrl);
  final path = (uri?.path.trim().isNotEmpty ?? false)
      ? uri!.path
      : normalizedUrl;
  return path.toLowerCase().endsWith('.svg');
}

ImageProvider<Object>? appNetworkImageProvider(String? imageUrl) {
  final normalizedUrl = imageUrl?.trim() ?? '';
  if (normalizedUrl.isEmpty || appRemoteImageIsSvg(normalizedUrl)) {
    return null;
  }

  return CachedNetworkImageProvider(normalizedUrl);
}

class AppRemoteImage extends StatelessWidget {
  final String imageUrl;
  final double? width;
  final double? height;
  final BoxFit fit;
  final Alignment alignment;
  final Widget? placeholder;
  final Widget? errorWidget;

  const AppRemoteImage({
    super.key,
    required this.imageUrl,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.alignment = Alignment.center,
    this.placeholder,
    this.errorWidget,
  });

  bool get _isSvg => appRemoteImageIsSvg(imageUrl);

  @override
  Widget build(BuildContext context) {
    if (_isSvg) {
      return SvgPicture.network(
        imageUrl,
        width: width,
        height: height,
        fit: fit,
        alignment: alignment,
        placeholderBuilder: (_) =>
            placeholder ??
            _DefaultImagePlaceholder(width: width, height: height),
      );
    }

    return CachedNetworkImage(
      imageUrl: imageUrl,
      width: width,
      height: height,
      fit: fit,
      alignment: alignment,
      fadeInDuration: const Duration(milliseconds: 150),
      placeholder: (_, _) =>
          placeholder ?? _DefaultImagePlaceholder(width: width, height: height),
      errorWidget: (_, _, _) => errorWidget ?? const SizedBox.shrink(),
    );
  }
}

class _DefaultImagePlaceholder extends StatelessWidget {
  final double? width;
  final double? height;

  const _DefaultImagePlaceholder({this.width, this.height});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: const Center(
        child: SizedBox(
          width: 18,
          height: 18,
          child: CircularProgressIndicator(strokeWidth: 2),
        ),
      ),
    );
  }
}
