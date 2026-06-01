import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/core/localization/presentation/cubit/language_cubit.dart';
import 'package:asemaa_elkoon/features/order_details/domain/entities/order_details_entity.dart';
import 'package:asemaa_elkoon/features/order_details/presentation/widgets/info_grid_row.dart';
import 'package:asemaa_elkoon/features/order_details/presentation/widgets/order_details_section_title.dart';
import 'package:asemaa_elkoon/features/order_details/presentation/widgets/order_header_card.dart';
import 'package:asemaa_elkoon/features/order_details/presentation/widgets/order_status_stepper.dart';
import 'package:asemaa_elkoon/features/order_details/presentation/widgets/order_technician_info_card.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

class OrderDetailsOverviewSection extends StatelessWidget {
  final OrderDetailsEntity order;
  final bool showStatusStepper;
  final bool showTechnicianInfo;
  final bool showManagerInfo;
  final String Function(OrderDetailsStatus status, AppLocalizations loc)?
  statusLabelBuilder;

  const OrderDetailsOverviewSection({
    super.key,
    required this.order,
    required this.showStatusStepper,
    required this.showTechnicianInfo,
    this.showManagerInfo = false,
    this.statusLabelBuilder,
  });

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final sectionSpacing = SizeConfig.h(12);
    final children = <Widget>[];

    if (showStatusStepper && order.status != OrderDetailsStatus.cancelled) {
      children.add(OrderStatusStepper(status: order.status));
      children.add(SizedBox(height: sectionSpacing));
      children.add(Divider(color: Colors.grey.shade200, height: 1));
      children.add(SizedBox(height: sectionSpacing));
    }

    children.add(
      OrderHeaderCard(order: order, statusLabelBuilder: statusLabelBuilder),
    );
    children.add(SizedBox(height: sectionSpacing));
    children.add(Divider(color: Colors.grey.shade200, height: 1));
    children.add(SizedBox(height: sectionSpacing));
    children.add(
      InfoGridRow(
        items: [
          InfoGridItem(
            label: loc.order_details_date,
            value: _formatDate(context, order.createdAt),
          ),
          InfoGridItem(
            label: loc.order_details_time,
            value: _formatTime(context, order.createdAt),
          ),
        ],
      ),
    );

    if (showTechnicianInfo && _showsTechnicianCard) {
      children.add(SizedBox(height: sectionSpacing));
      children.add(
        OrderDetailsSectionTitle(title: loc.order_details_technician_info),
      );
      children.add(SizedBox(height: SizeConfig.h(10)));
      children.add(
        OrderTechnicianInfoCard(
          name: order.visibleTechnicianName,
          phone: order.technician.phone,
          imageUrl: order.technician.imageUrl,
        ),
      );
    }

    if (showManagerInfo && order.hasManagerInfo) {
      children.add(SizedBox(height: sectionSpacing));
      children.add(
        OrderDetailsSectionTitle(title: loc.order_details_manager_info),
      );
      children.add(SizedBox(height: SizeConfig.h(10)));
      children.add(
        OrderTechnicianInfoCard(
          name: order.manager.name ?? '-',
          phone: order.manager.phone,
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: children,
    );
  }

  bool get _showsTechnicianCard => order.status == OrderDetailsStatus.pending
      ? order.hasTechnicianId
      : order.hasTechnicianInfo;

  String _formatDate(BuildContext context, DateTime? value) {
    if (value == null) return '-';
    final locale = context.select(
      (LanguageCubit cubit) => cubit.state.locale.languageCode,
    );
    return DateFormat('dd MMM yyyy', locale).format(value);
  }

  String _formatTime(BuildContext context, DateTime? value) {
    if (value == null) return '-';
    final locale = context.select(
      (LanguageCubit cubit) => cubit.state.locale.languageCode,
    );
    return DateFormat('hh:mm a', locale).format(value);
  }
}
