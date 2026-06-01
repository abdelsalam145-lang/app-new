import 'package:asemaa_elkoon/features/worker_app/domain/entities/technician_work_form_draft.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/entities/technician_work_form_type.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/entities/technician_work_media.dart';

abstract class TechnicianWorkFormDraftRepository {
  Future<TechnicianWorkFormDraft?> getDraft({
    required int orderId,
    required TechnicianWorkFormType formType,
  });

  Future<TechnicianWorkFormDraft> saveDraft(TechnicianWorkFormDraft draft);

  Future<List<TechnicianWorkMediaEntity>> cacheMediaFiles({
    required int orderId,
    required TechnicianWorkFormType formType,
    required List<TechnicianWorkMediaEntity> existingMedia,
    required List<TechnicianWorkMediaSource> sourceFiles,
  });

  Future<void> deleteMediaFile(TechnicianWorkMediaEntity media);

  Future<void> clearDraft({
    required int orderId,
    required TechnicianWorkFormType formType,
  });
}
