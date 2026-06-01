import 'package:asemaa_elkoon/features/worker_app/data/datasources/technician_media_picker_local_data_source.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/entities/technician_media_pick_source.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/entities/technician_work_media.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/repositories/technician_media_picker_repository.dart';

class TechnicianMediaPickerRepositoryImpl
    implements TechnicianMediaPickerRepository {
  final TechnicianMediaPickerLocalDataSource _localDataSource;

  const TechnicianMediaPickerRepositoryImpl({
    required TechnicianMediaPickerLocalDataSource localDataSource,
  }) : _localDataSource = localDataSource;

  @override
  Future<List<TechnicianWorkMediaSource>> pickMedia(
    TechnicianMediaPickSource source,
  ) {
    return _localDataSource.pickMedia(source);
  }
}
