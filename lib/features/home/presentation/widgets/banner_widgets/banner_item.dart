import 'package:asemaa_elkoon/core/constants/custom_images.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/core/widgets/app_remote_image.dart';
import 'package:asemaa_elkoon/features/home/domain/entities/ad_entity.dart';
import 'package:flutter/material.dart';

class BannerItem extends StatelessWidget {
  final AdEntity banner;
  final VoidCallback? onCtaTap;

  const BannerItem({super.key, required this.banner, this.onCtaTap});

  @override
  Widget build(BuildContext context) {
    final hasNetworkImage = banner.imageUrl.isNotEmpty;

    return GestureDetector(
      onTap: onCtaTap,
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(SizeConfig.w(20)),
        ),
        clipBehavior: Clip.hardEdge,
        child: hasNetworkImage
            ? AppRemoteImage(
                imageUrl: banner.imageUrl,
                fit: BoxFit.cover,
                errorWidget: Image.asset(Images.onboarding3, fit: BoxFit.cover),
              )
            : Image.asset(Images.onboarding3, fit: BoxFit.cover),
      ),
    );
  }
}
