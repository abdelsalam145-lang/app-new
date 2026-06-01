import 'dart:async';

import 'package:asemaa_elkoon/features/worker_app/domain/entities/technician_media_pick_source.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/entities/technician_work_media.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/repositories/technician_media_picker_repository.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/usecases/pick_technician_media_usecase.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/controllers/technician_media_picker_controller.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('TechnicianMediaPickerController', () {
    test('returns repository media when idle', () async {
      final repository = _FakeMediaPickerRepository(
        result: const [
          TechnicianWorkMediaSource(
            path: 'image.jpg',
            fileName: 'image.jpg',
            type: TechnicianWorkMediaType.image,
          ),
        ],
      );
      final controller = TechnicianMediaPickerController(
        pickMedia: PickTechnicianMediaUseCase(repository),
      );

      final result = await controller.pick(TechnicianMediaPickSource.gallery);

      expect(result, repository.result);
      expect(repository.calls, 1);
    });

    test('ignores concurrent pick requests while one is in progress', () async {
      final completer = Completer<List<TechnicianWorkMediaSource>>();
      final repository = _CompleterMediaPickerRepository(completer);
      final controller = TechnicianMediaPickerController(
        pickMedia: PickTechnicianMediaUseCase(repository),
      );

      final firstPick = controller.pick(TechnicianMediaPickSource.gallery);
      final secondPick = await controller.pick(
        TechnicianMediaPickSource.cameraPhoto,
      );

      expect(secondPick, isEmpty);
      expect(repository.calls, 1);

      completer.complete(const [
        TechnicianWorkMediaSource(
          path: 'video.mp4',
          fileName: 'video.mp4',
          type: TechnicianWorkMediaType.video,
        ),
      ]);

      expect(await firstPick, hasLength(1));
    });
  });
}

class _FakeMediaPickerRepository implements TechnicianMediaPickerRepository {
  final List<TechnicianWorkMediaSource> result;
  int calls = 0;

  _FakeMediaPickerRepository({required this.result});

  @override
  Future<List<TechnicianWorkMediaSource>> pickMedia(
    TechnicianMediaPickSource source,
  ) async {
    calls += 1;
    return result;
  }
}

class _CompleterMediaPickerRepository implements TechnicianMediaPickerRepository {
  final Completer<List<TechnicianWorkMediaSource>> _completer;
  int calls = 0;

  _CompleterMediaPickerRepository(this._completer);

  @override
  Future<List<TechnicianWorkMediaSource>> pickMedia(
    TechnicianMediaPickSource source,
  ) {
    calls += 1;
    return _completer.future;
  }
}
