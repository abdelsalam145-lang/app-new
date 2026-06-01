import 'package:asemaa_elkoon/core/constants/custom_images.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/features/order_details/domain/entities/order_details_entity.dart';
import 'package:asemaa_elkoon/features/order_details/presentation/utils/order_details_status_ui.dart';
import 'package:asemaa_elkoon/features/order_details/presentation/widgets/order_details_section_card.dart';
import 'package:asemaa_elkoon/features/order_details/presentation/widgets/order_status_stepper_node.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';

class OrderStatusStepper extends StatelessWidget {
  final OrderDetailsStatus status;

  const OrderStatusStepper({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final ui = status.uiModel;
    final inactiveColor = AppColors.dividerColor;
    final labelColor = AppColors.mutedTextColor;
    final steps = _buildSteps(loc);

    final children = <Widget>[];
    for (var index = 0; index < steps.length; index++) {
      final isReached = index <= ui.progressStepIndex;
      final isCurrent = index == ui.progressStepIndex;

      children.add(
        Expanded(
          flex: 6,
          child: OrderStatusStepperNode(
            label: steps[index].label,
            iconPath: steps[index].iconPath,
            isCurrent: isCurrent,
            isReached: isReached,
            activeColor: ui.accentColor,
            inactiveColor: inactiveColor,
            labelColor: labelColor,
          ),
        ),
      );

      if (index != steps.length - 1) {
        children.add(
          Expanded(
            flex: 1,
            child: Container(
              margin: EdgeInsets.only(bottom: SizeConfig.h(28)),
              height: SizeConfig.h(2),
              color: index < ui.progressStepIndex
                  ? ui.accentColor.withValues(alpha: 0.35)
                  : inactiveColor,
            ),
          ),
        );
      }
    }

    return OrderDetailsSectionCard(
      padding: EdgeInsets.fromLTRB(
        SizeConfig.w(18),
        SizeConfig.h(22),
        SizeConfig.w(18),
        SizeConfig.h(18),
      ),
      child: Row(children: children),
    );
  }

  List<({String label, String iconPath})> _buildSteps(AppLocalizations loc) {
    return [
      (
        label:
            (status == OrderDetailsStatus.assigned ||
                status == OrderDetailsStatus.accepted)
            ? loc.assigned
            : loc.order_details_step_assigned,
        iconPath: Images.orderProgressAssigned,
      ),
      (label: loc.technician_on_the_way, iconPath: Images.techOnTheWay),
      (label: loc.in_progress, iconPath: Images.orderProgressInProgress),
      (label: _finalStepLabel(loc), iconPath: _finalStepIconPath()),
    ];
  }

  String _finalStepLabel(AppLocalizations loc) {
    switch (status) {
      case OrderDetailsStatus.notComplete:
        return loc.not_complete;
      case OrderDetailsStatus.needSpareParts:
        return loc.need_spare_parts;
      case OrderDetailsStatus.rejected:
        return loc.rejected;
      default:
        return loc.complete;
    }
  }

  String _finalStepIconPath() {
    if (status == OrderDetailsStatus.needSpareParts) {
      return Images.spareParts;
    }
    return Images.orderProgressCompleted;
  }
}
