import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/core/validators/field_validator.dart';
import 'package:asemaa_elkoon/features/service_request/presentation/widgets/elevator_form/elevator_form_controller.dart';
import 'package:asemaa_elkoon/features/service_request/presentation/widgets/elevator_form_widgets/elevator_number_field_row.dart';
import 'package:asemaa_elkoon/features/widgets/app_field_styles.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';

class ElevatorNumberFields extends StatelessWidget {
  static const int _maxElevatorNumberLength = 4;

  final ElevatorFormController controller;
  final AppLocalizations loc;

  const ElevatorNumberFields({
    super.key,
    required this.controller,
    required this.loc,
  });

  @override
  Widget build(BuildContext context) {
    final numberControllers = controller.elevatorNumberControllers;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(loc.elevator_number, style: AppFieldStyles.title()),
        SizedBox(height: SizeConfig.h(8)),
        for (int index = 0; index < numberControllers.length; index++) ...[
          ElevatorNumberFieldRow(
            key: ValueKey(numberControllers[index]),
            maxLength: _maxElevatorNumberLength,
            controller: numberControllers[index],
            hint: loc.enter_elevator_number,
            addTooltip: loc.add_new_elevator,
            removeTooltip: loc.delete,
            isLastRow: index == numberControllers.length - 1,
            canAdd: controller.canAddElevatorNumberField,
            canRemove: controller.hasMultipleElevatorNumberFields,
            onAdd: controller.addElevatorNumberField,
            onRemove: () => controller.removeElevatorNumberField(index),
            validator: (value) => _validateElevatorNumber(value, index),
          ),
          if (index != numberControllers.length - 1)
            SizedBox(height: SizeConfig.h(12)),
        ],
      ],
    );
  }

  String? _validateElevatorNumber(String? value, int index) {
    final trimmedValue = value?.trim() ?? '';

    if (trimmedValue.isEmpty) {
      if (index == 0) {
        return loc.validation_required;
      }
      return null;
    }

    return FieldValidator.compose([
      FieldValidator.pattern(
        RegExp(r'^\d+$'),
        message: loc.validation_digits_only,
      ),
      FieldValidator.maxLength(
        _maxElevatorNumberLength,
        message: _maxElevatorNumberLengthMessage,
      ),
    ])(trimmedValue);
  }

  String get _maxElevatorNumberLengthMessage => loc.localeName.startsWith('ar')
      ? 'رقم المصعد يجب ألا يزيد عن 4 أرقام'
      : 'Elevator number cannot exceed 4 digits';
}
