import 'package:cached_network_image/cached_network_image.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ExecutionNetworkImage extends StatelessWidget {
  final String url;
  final BoxFit fit;
  final int? cacheWidth;
  final int? cacheHeight;
  final bool hideOnError;
  final VoidCallback? onLoadError;

  const ExecutionNetworkImage({
    super.key,
    required this.url,
    required this.fit,
    this.cacheWidth,
    this.cacheHeight,
    this.hideOnError = false,
    this.onLoadError,
  });

  @override
  Widget build(BuildContext context) {
    return Image(
      image: ResizeImage.resizeIfNeeded(
        cacheWidth,
        cacheHeight,
        CachedNetworkImageProvider(url),
      ),
      fit: fit,
      filterQuality: FilterQuality.medium,
      errorBuilder: (_, _, _) {
        if (onLoadError != null) {
          WidgetsBinding.instance.addPostFrameCallback((_) => onLoadError!());
        }
        return hideOnError
            ? const SizedBox.shrink()
            : const _EmptyMediaPlaceholder();
      },
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) return child;
        return Container(
          color: Colors.grey.shade100,
          alignment: Alignment.center,
          child: SizedBox(
            width: SizeConfig.w(22),
            height: SizeConfig.w(22),
            child: const CircularProgressIndicator(strokeWidth: 2),
          ),
        );
      },
    );
  }
}

class ExecutionMediaErrorCard extends StatelessWidget {
  final Future<void> Function() onRetry;

  const ExecutionMediaErrorCard({super.key, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final labelColor = CupertinoColors.systemGrey.resolveFrom(context);

    return ColoredBox(
      color: const Color(0xFFF8FAFC),
      child: Center(
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Padding(
            padding: EdgeInsets.all(SizeConfig.w(14)),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.broken_image_outlined,
                  size: SizeConfig.w(28),
                  color: AppColors.errorColor,
                ),
                SizedBox(height: SizeConfig.h(10)),
                Text(
                  loc.error_title,
                  textAlign: TextAlign.center,
                  style: CustomFont.cairoSemiBold(
                    fontSize: SizeConfig.h(12),
                    color: labelColor,
                  ),
                ),
                SizedBox(height: SizeConfig.h(10)),
                OutlinedButton.icon(
                  onPressed: onRetry,
                  icon: const Icon(Icons.refresh_rounded),
                  label: Text(loc.error_retry),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.primaryColor,
                    side: const BorderSide(color: AppColors.cardBorderColor),
                    padding: EdgeInsets.symmetric(
                      horizontal: SizeConfig.w(12),
                      vertical: SizeConfig.h(8),
                    ),
                    textStyle: CustomFont.cairoSemiBold(
                      fontSize: SizeConfig.h(12),
                      color: AppColors.primaryColor,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _EmptyMediaPlaceholder extends StatelessWidget {
  const _EmptyMediaPlaceholder();

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final labelColor = CupertinoColors.systemGrey.resolveFrom(context);

    return Container(
      color: const Color(0xFFF8FAFC),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(CupertinoIcons.photo, size: SizeConfig.w(28), color: labelColor),
          SizedBox(height: SizeConfig.h(10)),
          Text(
            loc.order_details_no_image,
            style: CustomFont.cairoSemiBold(
              fontSize: SizeConfig.h(13),
              color: labelColor,
            ),
          ),
        ],
      ),
    );
  }
}
