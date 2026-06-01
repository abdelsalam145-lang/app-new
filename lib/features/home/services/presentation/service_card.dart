import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/backend_image_url.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/core/widgets/app_remote_image.dart';
import 'package:asemaa_elkoon/features/home/domain/entities/category_entity.dart';
import 'package:flutter/material.dart';

class ServiceCard extends StatelessWidget {
  final CategoryEntity category;
  final double? height;
  final int index;

  const ServiceCard({
    super.key,
    required this.category,
    required this.index,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    final iconSize = SizeConfig.w(28);
    return Container(
      height: height,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(SizeConfig.w(16)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: SizeConfig.w(52),
            height: SizeConfig.w(52),
            child: Padding(
              padding: EdgeInsets.all(SizeConfig.w(12)),
              child: _CategoryImage(url: category.image, size: iconSize),
            ),
          ),
          SizedBox(height: SizeConfig.h(10)),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: SizeConfig.w(6)),
            child: Text(
              category.name,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: CustomFont.cairoMedium(
                fontSize: SizeConfig.h(12),
                color: Colors.black87,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CategoryImage extends StatelessWidget {
  final String? url;
  final double size;

  const _CategoryImage({this.url, required this.size});

  static final _fallback = const Icon(
    Icons.miscellaneous_services_rounded,
    color: Colors.grey,
  );

  @override
  Widget build(BuildContext context) {
    final u = resolveBackendImageUrl(url);
    if (u.isEmpty) return _fallback;

    return AppRemoteImage(
      imageUrl: u,
      width: size,
      height: size,
      fit: BoxFit.contain,
      errorWidget: _fallback,
      placeholder: SizedBox(width: size, height: size),
    );
  }
}
