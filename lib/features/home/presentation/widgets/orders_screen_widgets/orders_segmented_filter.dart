import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/features/home/domain/entities/order_entity.dart';
import 'package:asemaa_elkoon/features/home/presentation/widgets/orders_screen_widgets/orders_filter_tab.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';

enum OrdersFilter { all, active, finished }

extension OrdersFilterExt on OrdersFilter {
  String label(AppLocalizations loc) {
    switch (this) {
      case OrdersFilter.all:
        return loc.all_filter;
      case OrdersFilter.active:
        return loc.filter_active;
      case OrdersFilter.finished:
        return loc.filter_finished;
    }
  }

  bool matches(OrderEntity order) {
    switch (this) {
      case OrdersFilter.all:
        return true;
      case OrdersFilter.active:
        return order.status == OrderStatus.pending ||
            order.status == OrderStatus.assigned ||
            order.status == OrderStatus.accepted ||
            order.status == OrderStatus.arrived ||
            order.status == OrderStatus.inProgress;
      case OrdersFilter.finished:
        return order.status == OrderStatus.complete ||
            order.status == OrderStatus.notComplete ||
            order.status == OrderStatus.needSpareParts ||
            order.status == OrderStatus.rejected ||
            order.status == OrderStatus.cancelled;
    }
  }
}

class OrdersSegmentedFilter extends StatelessWidget {
  final OrdersFilter selected;
  final AppLocalizations loc;
  final ValueChanged<OrdersFilter> onSelect;

  const OrdersSegmentedFilter({
    super.key,
    required this.selected,
    required this.loc,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: const Color(0xFFF0F2F5),
        borderRadius: BorderRadius.circular(SizeConfig.w(14)),
      ),
      child: Row(
        children: OrdersFilter.values
            .map(
              (filter) => OrdersFilterTab(
                label: filter.label(loc),
                isActive: selected == filter,
                onTap: () => onSelect(filter),
              ),
            )
            .toList(),
      ),
    );
  }
}
