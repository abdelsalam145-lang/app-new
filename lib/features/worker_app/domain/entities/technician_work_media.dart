import 'package:equatable/equatable.dart';

enum TechnicianWorkMediaType {
  image,
  video;

  static TechnicianWorkMediaType fromPath(String path) {
    final ext = path.split('.').last.toLowerCase();
    return const {'mp4', 'mov', 'avi', 'mkv', 'webm', '3gp'}.contains(ext)
        ? TechnicianWorkMediaType.video
        : TechnicianWorkMediaType.image;
  }

  static TechnicianWorkMediaType fromJson(String? value) {
    return value == TechnicianWorkMediaType.video.name
        ? TechnicianWorkMediaType.video
        : TechnicianWorkMediaType.image;
  }
}

class TechnicianWorkMediaSource extends Equatable {
  final String path;
  final String fileName;
  final TechnicianWorkMediaType type;

  const TechnicianWorkMediaSource({
    required this.path,
    required this.fileName,
    required this.type,
  });

  @override
  List<Object?> get props => [path, fileName, type];
}

class TechnicianWorkMediaEntity extends Equatable {
  final String id;
  final String path;
  final String fileName;
  final TechnicianWorkMediaType type;

  const TechnicianWorkMediaEntity({
    required this.id,
    required this.path,
    required this.fileName,
    required this.type,
  });

  factory TechnicianWorkMediaEntity.fromJson(Map<String, dynamic> json) {
    return TechnicianWorkMediaEntity(
      id: (json['id'] as String?) ?? '',
      path: (json['path'] as String?) ?? '',
      fileName: (json['fileName'] as String?) ?? '',
      type: TechnicianWorkMediaType.fromJson(json['type'] as String?),
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'path': path, 'fileName': fileName, 'type': type.name};
  }

  @override
  List<Object?> get props => [id, path, fileName, type];
}
