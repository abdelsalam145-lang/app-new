import 'package:asemaa_elkoon/features/worker_app/domain/entities/technician_media_pick_source.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/entities/technician_work_media.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/repositories/technician_media_picker_repository.dart';

class PickTechnicianMediaUseCase {
  final TechnicianMediaPickerRepository _repository;

  const PickTechnicianMediaUseCase(this._repository);

  Future<List<TechnicianWorkMediaSource>> call(
    TechnicianMediaPickSource source,
  ) {
    return _repository.pickMedia(source);
  }
}
