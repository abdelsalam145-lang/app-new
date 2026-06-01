import 'package:asemaa_elkoon/features/home/domain/entities/order_entity.dart';
import 'package:asemaa_elkoon/features/manager_orders/domain/entities/manager_order_entity.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';

enum ManagerOrdersFilter { all, active, finished }

extension ManagerOrdersFilterExt on ManagerOrdersFilter {
  String label(AppLocalizations loc) {
    switch (this) {
      case ManagerOrdersFilter.all:
        return loc.all_filter;
      case ManagerOrdersFilter.active:
        return loc.filter_active;
      case ManagerOrdersFilter.finished:
        return loc.filter_finished;
    }
  }

  bool matches(ManagerOrderEntity order) {
    switch (this) {
      case ManagerOrdersFilter.all:
        return true;
      case ManagerOrdersFilter.active:
        return order.status == OrderStatus.pending ||
            order.status == OrderStatus.assigned ||
            order.status == OrderStatus.accepted ||
            order.status == OrderStatus.arrived ||
            order.status == OrderStatus.inProgress;
      case ManagerOrdersFilter.finished:
        return order.status == OrderStatus.complete ||
            order.status == OrderStatus.notComplete ||
            order.status == OrderStatus.needSpareParts ||
            order.status == OrderStatus.rejected ||
            order.status == OrderStatus.cancelled;
    }
  }
}
