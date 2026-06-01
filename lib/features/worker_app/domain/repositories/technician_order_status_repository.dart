import 'package:asemaa_elkoon/features/worker_app/domain/entities/update_technician_order_status_params.dart';

abstract class TechnicianOrderStatusRepository {
  Future<void> updateStatus(UpdateTechnicianOrderStatusParams params);
}
