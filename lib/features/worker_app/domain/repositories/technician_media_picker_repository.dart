import 'package:asemaa_elkoon/features/worker_app/domain/entities/technician_media_pick_source.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/entities/technician_work_media.dart';

abstract class TechnicianMediaPickerRepository {
  Future<List<TechnicianWorkMediaSource>> pickMedia(
    TechnicianMediaPickSource source,
  );
}
