import 'package:asemaa_elkoon/core/helper/backend_image_url.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/core/widgets/app_remote_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class RequestCardCategoryIcon extends StatelessWidget {
  final String category;
  final String? imageUrl;

  const RequestCardCategoryIcon({
    super.key,
    required this.category,
    this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    final resolvedImageUrl = resolveBackendImageUrl(imageUrl);
    final hasImage = resolvedImageUrl.isNotEmpty;

    return Container(
      width: SizeConfig.w(40),
      height: SizeConfig.w(40),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(SizeConfig.w(10)),
        border: Border.all(color: AppColors.cardBorderColor),
      ),
      clipBehavior: Clip.hardEdge,
      child: hasImage ? _buildImage(resolvedImageUrl) : _fallbackIcon(),
    );
  }

  Widget _buildImage(String url) {
    return AppRemoteImage(
      imageUrl: url,
      width: SizeConfig.w(40),
      height: SizeConfig.w(40),
      fit: BoxFit.contain,
      errorWidget: _fallbackIcon(),
      placeholder: SizedBox(width: SizeConfig.w(22), height: SizeConfig.w(22)),
    );
  }

  Widget _fallbackIcon() => Center(
    child: SvgPicture.asset(
      _iconPath(category),
      width: SizeConfig.w(22),
      height: SizeConfig.w(22),
      colorFilter: const ColorFilter.mode(
        AppColors.primaryColor,
        BlendMode.srcIn,
      ),
    ),
  );

  String _iconPath(String cat) {
    final lower = cat.toLowerCase();
    if (lower.contains('ØµÙŠØ§Ù†Ø©') || lower.contains('maintenance')) {
      return 'assets/icons/maintaince_icon.svg';
    }
    if (lower.contains('ØªØ±ÙƒÙŠØ¨') || lower.contains('install')) {
      return 'assets/icons/install.svg';
    }
    if (lower.contains('Ø£Ø¹Ø·Ø§Ù„') ||
        lower.contains('Ø¹Ø·Ù„') ||
        lower.contains('fault')) {
      return 'assets/icons/error.svg';
    }
    if (lower.contains('Ù‚Ø·Ø¹') || lower.contains('spare')) {
      return 'assets/icons/spare_parts.svg';
    }
    if (lower.contains('ÙØ­Øµ') || lower.contains('inspect')) {
      return 'assets/icons/inspection.svg';
    }
    return 'assets/icons/maintaince_icon.svg';
  }
}
