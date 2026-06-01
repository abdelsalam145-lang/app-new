import 'package:asemaa_elkoon/features/worker_app/domain/entities/technician_order_status.dart';

enum TechnicianEndWorkOutcome { complete, notComplete, needSpareParts }

TechnicianEndWorkOutcome? technicianEndWorkOutcomeFromStorageValue(
  String? raw,
) {
  switch ((raw ?? '').trim()) {
    case 'complete':
      return TechnicianEndWorkOutcome.complete;
    case 'notComplete':
    case 'not_complete':
      return TechnicianEndWorkOutcome.notComplete;
    case 'needSpareParts':
    case 'need_spare_parts':
      return TechnicianEndWorkOutcome.needSpareParts;
    default:
      return null;
  }
}

TechnicianEndWorkOutcome? technicianEndWorkOutcomeFromLegacyCompletion(
  bool? isComplete,
) {
  if (isComplete == null) return null;
  return isComplete
      ? TechnicianEndWorkOutcome.complete
      : TechnicianEndWorkOutcome.notComplete;
}

extension TechnicianEndWorkOutcomeX on TechnicianEndWorkOutcome {
  TechnicianOrderStatus get submissionStatus {
    switch (this) {
      case TechnicianEndWorkOutcome.complete:
        return TechnicianOrderStatus.complete;
      case TechnicianEndWorkOutcome.notComplete:
        return TechnicianOrderStatus.notComplete;
      case TechnicianEndWorkOutcome.needSpareParts:
        return TechnicianOrderStatus.needSpareParts;
    }
  }

  String get storageValue {
    switch (this) {
      case TechnicianEndWorkOutcome.complete:
        return 'complete';
      case TechnicianEndWorkOutcome.notComplete:
        return 'not_complete';
      case TechnicianEndWorkOutcome.needSpareParts:
        return 'need_spare_parts';
    }
  }
}
