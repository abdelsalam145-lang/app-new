import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/features/manager_orders/presentation/utils/manager_orders_filter.dart';
import 'package:asemaa_elkoon/features/manager_orders/presentation/widgets/manager_orders_filter_tab.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';

class ManagerOrdersSegmentedFilter extends StatelessWidget {
  final ManagerOrdersFilter selected;
  final AppLocalizations loc;
  final ValueChanged<ManagerOrdersFilter> onSelect;

  const ManagerOrdersSegmentedFilter({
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
        children: ManagerOrdersFilter.values
            .map(
              (filter) => ManagerOrdersFilterTab(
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
