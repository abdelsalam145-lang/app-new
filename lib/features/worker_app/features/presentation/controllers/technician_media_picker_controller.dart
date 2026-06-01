import 'package:asemaa_elkoon/features/worker_app/domain/entities/technician_media_pick_source.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/entities/technician_work_media.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/usecases/pick_technician_media_usecase.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

class TechnicianMediaPickerController {
  final PickTechnicianMediaUseCase _pickMedia;

  TechnicianMediaPickerController({required PickTechnicianMediaUseCase pickMedia})
    : _pickMedia = pickMedia;

  bool _isPicking = false;

  Future<List<TechnicianWorkMediaSource>> pick(
    TechnicianMediaPickSource source,
  ) async {
    if (_isPicking) return const [];

    _isPicking = true;
    try {
      return await _pickMedia(source);
    } on PlatformException catch (error) {
      if (error.code != 'already_active') {
        debugPrint('Technician media pick failed: $error');
      }
      return const [];
    } finally {
      _isPicking = false;
    }
  }
}
