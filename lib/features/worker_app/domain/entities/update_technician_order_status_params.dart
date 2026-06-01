import 'package:asemaa_elkoon/features/worker_app/domain/entities/technician_order_status.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/entities/technician_work_media.dart';

class UpdateTechnicianOrderStatusParams {
  final int orderId;
  final TechnicianOrderStatus status;
  final List<TechnicianWorkMediaEntity> imagesBefore;
  final List<TechnicianWorkMediaEntity> imagesAfter;
  final String? report;
  final String? reason;
  final String? spareParts;

  const UpdateTechnicianOrderStatusParams({
    required this.orderId,
    required this.status,
    this.imagesBefore = const [],
    this.imagesAfter = const [],
    this.report,
    this.reason,
    this.spareParts,
  });
}
