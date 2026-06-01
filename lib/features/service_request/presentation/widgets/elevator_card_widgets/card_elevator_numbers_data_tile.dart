import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/features/service_request/presentation/widgets/elevator_card_widgets/card_data_tile.dart';
import 'package:flutter/material.dart';

class CardElevatorNumbersDataTile extends StatefulWidget {
  final String label;
  final List<String> numbers;
  final bool allowSelection;
  final String? selectedNumber;
  final ValueChanged<String>? onNumberSelected;

  const CardElevatorNumbersDataTile({
    super.key,
    required this.label,
    required this.numbers,
    required this.allowSelection,
    this.selectedNumber,
    this.onNumberSelected,
  });

  @override
  State<CardElevatorNumbersDataTile> createState() =>
      _CardElevatorNumbersDataTileState();
}

class _CardElevatorNumbersDataTileState
    extends State<CardElevatorNumbersDataTile> {
  late String _selectedNumber;

  @override
  void initState() {
    super.initState();
    _selectedNumber = widget.selectedNumber ?? widget.numbers.first;
  }

  @override
  void didUpdateWidget(covariant CardElevatorNumbersDataTile oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.numbers.isEmpty) return;

    if (widget.selectedNumber != null &&
        widget.selectedNumber != _selectedNumber &&
        widget.numbers.contains(widget.selectedNumber)) {
      _selectedNumber = widget.selectedNumber!;
    } else if (!widget.numbers.contains(_selectedNumber)) {
      _selectedNumber = widget.numbers.first;
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.allowSelection || widget.numbers.length == 1) {
      final display = (widget.selectedNumber?.trim().isNotEmpty == true)
          ? widget.selectedNumber!
          : widget.numbers.join(', ');
      return DataTile(
        icon: Icons.confirmation_number_outlined,
        label: widget.label,
        text: display,
      );
    }

    return DataTile(
      icon: Icons.confirmation_number_outlined,
      label: widget.label,
      child: PopupMenuButton<String>(
        initialValue: _selectedNumber,
        tooltip: widget.label,
        padding: EdgeInsets.zero,
        elevation: 10,
        color: Colors.white,
        shadowColor: Colors.black.withValues(alpha: 0.12),
        surfaceTintColor: Colors.white,
        position: PopupMenuPosition.under,
        offset: Offset(0, SizeConfig.h(6)),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(SizeConfig.w(16)),
        ),
        onSelected: (value) {
          setState(() => _selectedNumber = value);
          widget.onNumberSelected?.call(value);
        },
        itemBuilder: (context) {
          return [
            for (final number in widget.numbers)
              PopupMenuItem<String>(
                value: number,
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        number,
                        style: CustomFont.cairoSemiBold(
                          fontSize: SizeConfig.h(12),
                          color: Colors.black,
                        ),
                      ),
                    ),
                    if (number == _selectedNumber)
                      Icon(
                        Icons.check_rounded,
                        size: SizeConfig.w(18),
                        color: AppColors.primaryColor,
                      ),
                  ],
                ),
              ),
          ];
        },
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Expanded(
              child: Text(
                _selectedNumber,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: CustomFont.cairoSemiBold(
                  fontSize: SizeConfig.h(13),
                  color: Colors.black,
                ),
              ),
            ),
            SizedBox(width: SizeConfig.w(4)),
            Icon(
              Icons.keyboard_arrow_down_rounded,
              size: SizeConfig.w(15),
              color: AppColors.mutedTextColor,
            ),
          ],
        ),
      ),
    );
  }
}
