import 'package:asemaa_elkoon/features/auth/domain/entities/city_entity.dart';
import 'package:asemaa_elkoon/features/auth/domain/entities/user_entity.dart';

class UpdateProfileParams {
  final String fullName;
  final String phoneNumber;
  final UserCity city;
  final String address;
  final double lat;
  final double lng;
  final String? imagePath;

  const UpdateProfileParams({
    required this.fullName,
    required this.phoneNumber,
    required this.city,
    required this.address,
    required this.lat,
    required this.lng,
    this.imagePath,
  });

  factory UpdateProfileParams.fromUser(
    UserEntity user, {
    String? fullName,
    String? imagePath,
  }) {
    return UpdateProfileParams(
      fullName: fullName ?? user.fullName,
      phoneNumber: user.phoneNumber,
      city: user.city,
      address: user.address,
      lat: user.lat,
      lng: user.lng,
      imagePath: imagePath,
    );
  }
}
