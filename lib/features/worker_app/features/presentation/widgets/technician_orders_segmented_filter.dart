import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/utils/technician_orders_filter.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/widgets/technician_orders_filter_tab.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';

class TechnicianOrdersSegmentedFilter extends StatelessWidget {
  final TechnicianOrdersFilter selected;
  final AppLocalizations loc;
  final ValueChanged<TechnicianOrdersFilter> onSelect;

  const TechnicianOrdersSegmentedFilter({
    super.key,
    required this.selected,
    required this.loc,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(SizeConfig.w(4)),
      decoration: BoxDecoration(
        color: const Color(0xFFF0F2F5),
        borderRadius: BorderRadius.circular(SizeConfig.w(14)),
      ),
      child: Row(
        children: TechnicianOrdersFilter.values
            .map(
              (filter) => TechnicianOrdersFilterTab(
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
