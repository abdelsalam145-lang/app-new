import 'package:asemaa_elkoon/features/worker_app/data/datasources/technician_work_form_data_local_data_source.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/entities/technician_work_form_draft.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/entities/technician_work_form_type.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/entities/technician_work_media.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/repositories/technician_work_form_draft_repository.dart';

class TechnicianWorkFormDraftRepositoryImpl
    implements TechnicianWorkFormDraftRepository {
  final TechnicianWorkFormDataLocalDataSource _localDataSource;

  const TechnicianWorkFormDraftRepositoryImpl({
    required TechnicianWorkFormDataLocalDataSource localDataSource,
  }) : _localDataSource = localDataSource;

  @override
  Future<TechnicianWorkFormDraft?> getDraft({
    required int orderId,
    required TechnicianWorkFormType formType,
  }) {
    return _localDataSource.getDraft(orderId: orderId, formType: formType);
  }

  @override
  Future<TechnicianWorkFormDraft> saveDraft(TechnicianWorkFormDraft draft) {
    return _localDataSource.saveDraft(draft);
  }

  @override
  Future<List<TechnicianWorkMediaEntity>> cacheMediaFiles({
    required int orderId,
    required TechnicianWorkFormType formType,
    required List<TechnicianWorkMediaEntity> existingMedia,
    required List<TechnicianWorkMediaSource> sourceFiles,
  }) {
    return _localDataSource.cacheMediaFiles(
      orderId: orderId,
      formType: formType,
      existingMedia: existingMedia,
      sourceFiles: sourceFiles,
    );
  }

  @override
  Future<void> deleteMediaFile(TechnicianWorkMediaEntity media) {
    return _localDataSource.deleteMediaFile(media);
  }

  @override
  Future<void> clearDraft({
    required int orderId,
    required TechnicianWorkFormType formType,
  }) {
    return _localDataSource.clearDraft(orderId: orderId, formType: formType);
  }
}
