import 'package:asemaa_elkoon/features/worker_app/domain/entities/technician_order_entity.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/entities/technician_order_status.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';

enum TechnicianOrdersFilter { all, active, finished }

extension TechnicianOrdersFilterX on TechnicianOrdersFilter {
  String label(AppLocalizations loc) {
    switch (this) {
      case TechnicianOrdersFilter.all:
        return loc.all_filter;
      case TechnicianOrdersFilter.active:
        return loc.filter_active;
      case TechnicianOrdersFilter.finished:
        return loc.filter_finished;
    }
  }

  bool matches(TechnicianOrderEntity order) {
    switch (this) {
      case TechnicianOrdersFilter.all:
        return true;
      case TechnicianOrdersFilter.active:
        return order.status == TechnicianOrderStatus.pending ||
            order.status == TechnicianOrderStatus.assigned ||
            order.status == TechnicianOrderStatus.accepted ||
            order.status == TechnicianOrderStatus.arrived ||
            order.status == TechnicianOrderStatus.inProgress;
      case TechnicianOrdersFilter.finished:
        return order.status == TechnicianOrderStatus.complete ||
            order.status == TechnicianOrderStatus.notComplete ||
            order.status == TechnicianOrderStatus.needSpareParts ||
            order.status == TechnicianOrderStatus.rejected ||
            order.status == TechnicianOrderStatus.cancelled;
    }
  }
}
