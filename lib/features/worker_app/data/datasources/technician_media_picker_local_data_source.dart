import 'package:asemaa_elkoon/features/worker_app/domain/entities/technician_media_pick_source.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/entities/technician_work_media.dart';
import 'package:image_picker/image_picker.dart';

abstract class TechnicianMediaPickerLocalDataSource {
  Future<List<TechnicianWorkMediaSource>> pickMedia(
    TechnicianMediaPickSource source,
  );
}

class TechnicianMediaPickerLocalDataSourceImpl
    implements TechnicianMediaPickerLocalDataSource {
  final ImagePicker _picker;

  TechnicianMediaPickerLocalDataSourceImpl({ImagePicker? picker})
    : _picker = picker ?? ImagePicker();

  @override
  Future<List<TechnicianWorkMediaSource>> pickMedia(
    TechnicianMediaPickSource source,
  ) async {
    final files = switch (source) {
      TechnicianMediaPickSource.cameraPhoto => [
        ?await _picker.pickImage(
          source: ImageSource.camera,
          imageQuality: 70,
        ),
      ],
      TechnicianMediaPickSource.cameraVideo => [
        ?await _picker.pickVideo(source: ImageSource.camera),
      ],
      TechnicianMediaPickSource.gallery => await _picker.pickMultipleMedia(
        imageQuality: 70,
      ),
    };

    return files.map(_mapToSource).toList(growable: false);
  }

  TechnicianWorkMediaSource _mapToSource(XFile file) {
    final fileName = file.name.trim().isEmpty
        ? file.path.split(RegExp(r'[\\/]')).last
        : file.name;

    return TechnicianWorkMediaSource(
      path: file.path,
      fileName: fileName,
      type: TechnicianWorkMediaType.fromPath(file.path),
    );
  }
}
