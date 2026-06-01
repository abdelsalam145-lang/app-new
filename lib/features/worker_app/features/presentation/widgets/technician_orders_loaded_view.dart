import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/entities/technician_order_entity.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/utils/technician_home_visible_orders.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/utils/technician_orders_filter.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/widgets/technician_order_card.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/widgets/technician_orders_empty_state.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/widgets/technician_orders_segmented_filter.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';

class TechnicianOrdersLoadedView extends StatelessWidget {
  final List<TechnicianOrderEntity> orders;
  final TechnicianOrdersFilter selectedFilter;
  final AppLocalizations loc;
  final ValueChanged<TechnicianOrdersFilter> onFilterChanged;
  final ValueChanged<TechnicianOrderEntity> onOrderTap;
  final Future<void> Function() onRefresh;

  const TechnicianOrdersLoadedView({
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
      return TechnicianOrdersEmptyState(message: loc.technician_no_orders);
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
            child: TechnicianOrdersSegmentedFilter(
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
                      TechnicianOrdersEmptyState(message: loc.no_orders_found),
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
                      return TechnicianOrderCard(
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

  List<TechnicianOrderEntity> _buildFilteredOrders() {
    return orders.where((order) => selectedFilter.matches(order)).toList()
      ..sort(compareTechnicianOrders);
  }
}
