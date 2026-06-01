import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/features/manager_orders/domain/entities/manager_order_entity.dart';
import 'package:asemaa_elkoon/features/manager_orders/presentation/utils/manager_orders_filter.dart';
import 'package:asemaa_elkoon/features/manager_orders/presentation/widgets/manager_order_card.dart';
import 'package:asemaa_elkoon/features/manager_orders/presentation/widgets/manager_orders_empty_state.dart';
import 'package:asemaa_elkoon/features/manager_orders/presentation/widgets/manager_orders_segmented_filter.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';

class ManagerOrdersLoadedView extends StatelessWidget {
  final List<ManagerOrderEntity> orders;
  final ManagerOrdersFilter selectedFilter;
  final AppLocalizations loc;
  final ValueChanged<ManagerOrdersFilter> onFilterChanged;
  final ValueChanged<ManagerOrderEntity> onOrderTap;
  final Future<void> Function() onRefresh;

  const ManagerOrdersLoadedView({
    super.key,
    required this.orders,
    required this.selectedFilter,
    required this.loc,
    required this.onFilterChanged,
    required this.onOrderTap,
    required this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {
    if (orders.isEmpty) {
      return ManagerOrdersEmptyState(message: loc.manager_no_orders);
    }

    final filteredOrders = _buildFilteredOrders();

    return RefreshIndicator(
      onRefresh: onRefresh,
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(
              SizeConfig.w(20),
              SizeConfig.h(12),
              SizeConfig.w(20),
              0,
            ),
            child: ManagerOrdersSegmentedFilter(
              selected: selectedFilter,
              loc: loc,
              onSelect: onFilterChanged,
            ),
          ),
          Expanded(
            child: filteredOrders.isEmpty
                ? ListView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: EdgeInsets.only(top: SizeConfig.h(64)),
                    children: [
                      ManagerOrdersEmptyState(message: loc.no_orders_found),
                    ],
                  )
                : ListView.separated(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: EdgeInsets.symmetric(
                      horizontal: SizeConfig.w(20),
                      vertical: SizeConfig.h(12),
                    ),
                    itemCount: filteredOrders.length,
                    separatorBuilder: (_, _) =>
                        SizedBox(height: SizeConfig.h(12)),
                    itemBuilder: (context, index) {
                      final order = filteredOrders[index];
                      return ManagerOrderCard(
                        order: order,
                        onTap: () => onOrderTap(order),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  List<ManagerOrderEntity> _buildFilteredOrders() {
    return orders.where((order) => selectedFilter.matches(order)).toList()
      ..sort((a, b) {
        if (a.createdAt == null && b.createdAt == null) return 0;
        if (a.createdAt == null) return 1;
        if (b.createdAt == null) return -1;
        return b.createdAt!.compareTo(a.createdAt!);
      });
  }
}
