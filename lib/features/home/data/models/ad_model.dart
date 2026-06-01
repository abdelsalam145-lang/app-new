import 'package:asemaa_elkoon/features/home/domain/entities/ad_entity.dart';

class AdModel extends AdEntity {
  const AdModel({
    required super.id,
    required super.name,
    required super.imageUrl,
  });

  factory AdModel.fromJson(Map<String, dynamic> json) => AdModel(
    id: json['id'] as int,
    name: json['name'] as String? ?? '',
    imageUrl: json['image'] as String? ?? '',
  );
}
