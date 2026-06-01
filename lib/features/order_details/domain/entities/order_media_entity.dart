import 'package:equatable/equatable.dart';

enum OrderMediaType { image, video, unknown }

class OrderMediaEntity extends Equatable {
  final String url;
  final OrderMediaType type;

  const OrderMediaEntity({required this.url, required this.type});

  bool get isVideo => type == OrderMediaType.video;

  bool get isImage => type == OrderMediaType.image;

  OrderMediaEntity copyWith({String? url, OrderMediaType? type}) {
    return OrderMediaEntity(url: url ?? this.url, type: type ?? this.type);
  }

  factory OrderMediaEntity.fromUrl(String url, {String? mediaType}) {
    return OrderMediaEntity(
      url: url.trim(),
      type: _resolveType(mediaType: mediaType, url: url),
    );
  }

  static OrderMediaType _resolveType({String? mediaType, required String url}) {
    final normalizedType = mediaType?.trim().toLowerCase() ?? '';
    if (normalizedType == 'video') return OrderMediaType.video;
    if (normalizedType == 'image') return OrderMediaType.image;

    final normalizedUrl = url.trim().toLowerCase();
    if (RegExp(
      r'\.(mp4|mov|avi|mkv|webm|m4v)(\?.*)?$',
    ).hasMatch(normalizedUrl)) {
      return OrderMediaType.video;
    }
    if (RegExp(
      r'\.(jpg|jpeg|png|gif|bmp|webp|heic|heif|svg)(\?.*)?$',
    ).hasMatch(normalizedUrl)) {
      return OrderMediaType.image;
    }
    return OrderMediaType.unknown;
  }

  @override
  List<Object?> get props => [url, type];
}
