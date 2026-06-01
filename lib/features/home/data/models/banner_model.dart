import 'package:asemaa_elkoon/features/home/domain/entities/banner_entity.dart';

class BannerModel extends BannerEntity {
  const BannerModel({
    required super.title,
    required super.subtitle,
    required super.imageUrl,
    required super.ctaText,
  });

  factory BannerModel.fromJson(Map<String, dynamic> json) => BannerModel(
    title: json['title'] as String? ?? '',
    subtitle: json['subtitle'] as String? ?? '',
    imageUrl: json['image_url'] as String? ?? '',
    ctaText: json['cta_text'] as String? ?? '',
  );
}
