import 'package:asemaa_elkoon/features/auth/domain/entities/city_entity.dart';
import 'package:asemaa_elkoon/features/auth/domain/entities/user_entity.dart';
import 'package:asemaa_elkoon/features/profile/domain/entities/update_profile_params.dart';

class ProfileModel extends UserEntity {
  final int id;

  const ProfileModel({
    required this.id,
    required super.fullName,
    required super.phoneNumber,
    required super.city,
    required super.address,
    required super.lat,
    required super.lng,
    super.imageUrl,
    super.averageRate,
  });

  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    final data = json['data'] as Map<String, dynamic>? ?? json;
    return ProfileModel(
      id: data['id'] as int? ?? 0,
      fullName: data['name'] as String? ?? '',
      phoneNumber: data['phone'] as String? ?? '',
      city: UserCity.fromApi(data['city'] as String? ?? ''),
      address: data['address'] as String? ?? '',
      lat: double.tryParse(data['lat']?.toString() ?? '') ?? 0.0,
      lng: double.tryParse(data['long']?.toString() ?? '') ?? 0.0,
      imageUrl: _firstNonEmpty([
        data['image'],
        data['avatar'],
        data['avatar_url'],
        data['image_url'],
      ]),
      averageRate: double.tryParse(data['average_rate']?.toString() ?? ''),
    );
  }

  static Map<String, dynamic> buildRequestBody(UpdateProfileParams params) => {
    'name': params.fullName,
    'phone': _normalizePhone(params.phoneNumber),
    'city': params.city.apiValue,
    'address': params.address,
    'lat': params.lat.toString(),
    'long': params.lng.toString(),
  };

  @override
  ProfileModel copyWith({
    int? id,
    String? fullName,
    String? phoneNumber,
    UserCity? city,
    String? address,
    double? lat,
    double? lng,
    String? imageUrl,
    double? averageRate,
  }) => ProfileModel(
    id: id ?? this.id,
    fullName: fullName ?? this.fullName,
    phoneNumber: phoneNumber ?? this.phoneNumber,
    city: city ?? this.city,
    address: address ?? this.address,
    lat: lat ?? this.lat,
    lng: lng ?? this.lng,
    imageUrl: imageUrl ?? this.imageUrl,
    averageRate: averageRate ?? this.averageRate,
  );

  static String _normalizePhone(String phoneNumber) {
    var digits = phoneNumber.replaceAll(RegExp(r'[^0-9]'), '');
    if (digits.startsWith('00966')) return digits.substring(5);
    if (digits.startsWith('966')) return digits.substring(3);
    if (digits.startsWith('05')) return digits.substring(1);
    return digits;
  }

  static String? _firstNonEmpty(Iterable<dynamic> values) {
    for (final value in values) {
      final text = value?.toString().trim() ?? '';
      if (text.isNotEmpty) return text;
    }
    return null;
  }
}
