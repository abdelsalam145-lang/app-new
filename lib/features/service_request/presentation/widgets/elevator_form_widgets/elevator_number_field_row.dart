import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/features/service_request/presentation/widgets/elevator_form_widgets/elevator_number_action_button.dart';
import 'package:asemaa_elkoon/features/widgets/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class ElevatorNumberFieldRow extends StatelessWidget {
  final int maxLength;
  final TextEditingController controller;
  final String hint;
  final String addTooltip;
  final String removeTooltip;
  final bool isLastRow;
  final bool canAdd;
  final bool canRemove;
  final VoidCallback onAdd;
  final VoidCallback onRemove;
  final String? Function(String?) validator;

  const ElevatorNumberFieldRow({
    super.key,
    required this.maxLength,
    required this.controller,
    required this.hint,
    required this.addTooltip,
    required this.removeTooltip,
    required this.isLastRow,
    required this.canAdd,
    required this.canRemove,
    required this.onAdd,
    required this.onRemove,
    required this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: AppTextField(
            hint: hint,
            controller: controller,
            icon: Icon(
              Icons.pin_outlined,
              color: AppColors.secondaryColor,
              size: SizeConfig.w(20),
            ),
            suffixIcon: canRemove
                ? _InlineDeleteButton(
                    removeTooltip: removeTooltip,
                    onRemove: onRemove,
                  )
                : null,
            keyboardType: TextInputType.number,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
              LengthLimitingTextInputFormatter(maxLength),
            ],
            validator: validator,
          ),
        ),
        if (isLastRow) ...[
          SizedBox(width: SizeConfig.w(12)),
          ElevatorNumberActionButton(
            icon: Icons.add,
            tooltip: addTooltip,
            backgroundColor: AppColors.primaryColor,
            foregroundColor: Colors.white,
            onPressed: canAdd ? onAdd : null,
          ),
        ],
      ],
    );
  }
}

class _InlineDeleteButton extends StatelessWidget {
  final String removeTooltip;
  final VoidCallback onRemove;

  const _InlineDeleteButton({
    required this.removeTooltip,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: removeTooltip,
      child: IconButton(
        onPressed: onRemove,
        padding: EdgeInsets.all(SizeConfig.w(8)),
        constraints: BoxConstraints(
          minWidth: SizeConfig.w(36),
          minHeight: SizeConfig.h(36),
        ),
        splashRadius: SizeConfig.w(18),
        icon: Icon(
          Icons.delete_outline_rounded,
          color: AppColors.errorColor,
          size: SizeConfig.w(16),
        ),
      ),
    );
  }
}
