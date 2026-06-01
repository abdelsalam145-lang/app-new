import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/features/order_details/presentation/widgets/order_details_section_card.dart';
import 'package:asemaa_elkoon/features/order_details/presentation/widgets/order_status_stepper_node.dart';
import 'package:flutter/material.dart';

class TechnicianWorkFormStepItem {
  final String label;
  final String iconPath;

  const TechnicianWorkFormStepItem({
    required this.label,
    required this.iconPath,
  });
}

class TechnicianWorkFormStepper extends StatelessWidget {
  final List<TechnicianWorkFormStepItem> steps;
  final int currentStep;
  final int? maxReachedStep;
  final ValueChanged<int>? onStepTapped;

  const TechnicianWorkFormStepper({
    super.key,
    required this.steps,
    required this.currentStep,
    this.maxReachedStep,
    this.onStepTapped,
  });

  @override
  Widget build(BuildContext context) {
    final inactiveColor = AppColors.dividerColor;
    final labelColor = AppColors.mutedTextColor;
    final reachedUpTo = maxReachedStep ?? currentStep;
    final children = <Widget>[];

    for (var index = 0; index < steps.length; index++) {
      final isReached = index <= reachedUpTo;
      final isCurrent = index == currentStep;
      final canTap = onStepTapped != null && index <= reachedUpTo;

      children.add(
        Expanded(
          flex: 6,
          child: InkWell(
            borderRadius: BorderRadius.circular(SizeConfig.w(18)),
            onTap: canTap ? () => onStepTapped!(index) : null,
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: SizeConfig.h(4)),
              child: OrderStatusStepperNode(
                label: steps[index].label,
                iconPath: steps[index].iconPath,
                isCurrent: isCurrent,
                isReached: isReached,
                activeColor: AppColors.primaryColor,
                inactiveColor: inactiveColor,
                labelColor: labelColor,
                nodeText: '${index + 1}',
              ),
            ),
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
              color: index < reachedUpTo
                  ? AppColors.primaryColor.withValues(alpha: 0.35)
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
}
