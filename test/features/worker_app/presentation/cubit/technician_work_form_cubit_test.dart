import 'package:asemaa_elkoon/features/worker_app/domain/entities/technician_end_work_outcome.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/entities/technician_work_form_draft.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/entities/technician_work_form_type.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/entities/technician_work_media.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/entities/technician_order_status.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/repositories/technician_work_form_draft_repository.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/cubit/technician_work_form_cubit.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/cubit/technician_work_form_state.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('TechnicianEndWorkFormCubit', () {
    test('requires spare parts text for need spare parts outcome', () async {
      final cubit = TechnicianEndWorkFormCubit(
        orderId: 7,
        draftRepository: _FakeDraftRepository(),
      );
      addTearDown(cubit.close);
      await Future<void>.delayed(Duration.zero);

      await cubit.addMediaFiles([
        const TechnicianWorkMediaSource(
          path: 'after.jpg',
          fileName: 'after.jpg',
          type: TechnicianWorkMediaType.image,
        ),
      ]);
      cubit.setEndWorkOutcome(TechnicianEndWorkOutcome.needSpareParts);

      expect(
        cubit.validateForSubmission(),
        TechnicianWorkFormValidationError.sparePartsRequired,
      );
    });

    test('builds need spare parts submission params', () async {
      final cubit = TechnicianEndWorkFormCubit(
        orderId: 7,
        draftRepository: _FakeDraftRepository(),
      );
      addTearDown(cubit.close);
      await Future<void>.delayed(Duration.zero);

      await cubit.addMediaFiles([
        const TechnicianWorkMediaSource(
          path: 'after.jpg',
          fileName: 'after.jpg',
          type: TechnicianWorkMediaType.image,
        ),
      ]);
      cubit.setEndWorkOutcome(TechnicianEndWorkOutcome.needSpareParts);
      cubit.setSpareParts('Door roller and control board');

      final params = cubit.buildSubmissionParams();

      expect(params.status, TechnicianOrderStatus.needSpareParts);
      expect(params.spareParts, 'Door roller and control board');
      expect(params.imagesAfter, hasLength(1));
      expect(cubit.validateForSubmission(), isNull);
    });
  });
}

class _FakeDraftRepository implements TechnicianWorkFormDraftRepository {
  @override
  Future<List<TechnicianWorkMediaEntity>> cacheMediaFiles({
    required int orderId,
    required TechnicianWorkFormType formType,
    required List<TechnicianWorkMediaEntity> existingMedia,
    required List<TechnicianWorkMediaSource> sourceFiles,
  }) async {
    return [
      ...existingMedia,
      ...sourceFiles.map(
        (file) => TechnicianWorkMediaEntity(
          id: file.fileName,
          path: file.path,
          fileName: file.fileName,
          type: file.type,
        ),
      ),
    ];
  }

  @override
  Future<void> clearDraft({
    required int orderId,
    required TechnicianWorkFormType formType,
  }) async {}

  @override
  Future<void> deleteMediaFile(TechnicianWorkMediaEntity media) async {}

  @override
  Future<TechnicianWorkFormDraft?> getDraft({
    required int orderId,
    required TechnicianWorkFormType formType,
  }) async {
    return null;
  }

  @override
  Future<TechnicianWorkFormDraft> saveDraft(
    TechnicianWorkFormDraft draft,
  ) async {
    return draft;
  }
}
