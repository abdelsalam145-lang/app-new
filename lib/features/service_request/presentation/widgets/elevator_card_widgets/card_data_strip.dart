import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/features/service_request/domain/entities/elevator_entity.dart';
import 'package:asemaa_elkoon/features/service_request/presentation/widgets/elevator_card_widgets/card_data_tile.dart';
import 'package:asemaa_elkoon/features/service_request/presentation/widgets/elevator_card_widgets/card_elevator_numbers_data_tile.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/cupertino.dart';

class DataStrip extends StatelessWidget {
  final ElevatorEntity elevator;
  final bool allowNumberSelection;
  final String? selectedNumber;
  final ValueChanged<String>? onNumberSelected;

  const DataStrip({
    super.key,
    required this.elevator,
    this.allowNumberSelection = false,
    this.selectedNumber,
    this.onNumberSelected,
  });

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final elevatorNumbers = elevator.sanitizedElevatorNumbers;
    final tiles = <Widget>[
      if (elevatorNumbers.isNotEmpty)
        CardElevatorNumbersDataTile(
          label: loc.elevator_number,
          numbers: elevatorNumbers,
          allowSelection: allowNumberSelection,
          selectedNumber: selectedNumber,
          onNumberSelected: onNumberSelected,
        ),
      if (elevator.normalizedCity != null)
        DataTile(
          icon: CupertinoIcons.location_solid,
          label: loc.city,
          text: elevator.normalizedCity!,
          textDirection: null,
        ),
    ];
    if (tiles.isEmpty) return const SizedBox.shrink();
    if (tiles.length == 1) return tiles.first;

    return Row(
      children: [
        for (int i = 0; i < tiles.length; i++) ...[
          if (i > 0) SizedBox(width: SizeConfig.w(10)),
          Expanded(child: tiles[i]),
        ],
      ],
    );
  }
}
