import 'package:asemaa_elkoon/features/auth/domain/entities/city_entity.dart';

class UserEntity {
  final String fullName;
  final String phoneNumber;
  final UserCity city;
  final String address;
  final double lat;
  final double lng;
  final String? imageUrl;
  final double? averageRate;

  const UserEntity({
    required this.fullName,
    required this.phoneNumber,
    required this.city,
    required this.address,
    required this.lat,
    required this.lng,
    this.imageUrl,
    this.averageRate,
  });

  UserEntity copyWith({
    String? fullName,
    String? phoneNumber,
    UserCity? city,
    String? address,
    double? lat,
    double? lng,
    String? imageUrl,
    double? averageRate,
  }) {
    return UserEntity(
      fullName: fullName ?? this.fullName,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      city: city ?? this.city,
      address: address ?? this.address,
      lat: lat ?? this.lat,
      lng: lng ?? this.lng,
      imageUrl: imageUrl ?? this.imageUrl,
      averageRate: averageRate ?? this.averageRate,
    );
  }
}
