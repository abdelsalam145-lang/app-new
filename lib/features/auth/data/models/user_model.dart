import 'package:asemaa_elkoon/features/auth/domain/entities/city_entity.dart';
import 'package:asemaa_elkoon/features/auth/domain/entities/user_entity.dart';

class UserModel extends UserEntity {
  final int id;

  const UserModel({
    required this.id,
    required super.fullName,
    required super.phoneNumber,
    required super.city,
    required super.address,
    required super.lat,
    required super.lng,
    super.imageUrl,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    final rawLng = json['lng'] ?? json['long'];

    return UserModel(
      id: json['id'] as int,
      fullName: json['name'] as String? ?? '',
      phoneNumber: json['phone'] as String? ?? '',
      city: UserCity.fromApi(json['city'] as String? ?? ''),
      address: json['address'] as String? ?? '',
      lat: double.tryParse(json['lat']?.toString() ?? '') ?? 0.0,
      lng: double.tryParse(rawLng?.toString() ?? '') ?? 0.0,
      imageUrl: _firstNonEmpty([
        json['image'],
        json['avatar'],
        json['avatar_url'],
        json['image_url'],
      ]),
    );
  }

  static String? _firstNonEmpty(Iterable<dynamic> values) {
    for (final value in values) {
      final text = value?.toString().trim() ?? '';
      if (text.isNotEmpty) return text;
    }
    return null;
  }
}
