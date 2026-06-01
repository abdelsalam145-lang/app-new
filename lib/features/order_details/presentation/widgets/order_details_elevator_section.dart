import 'package:asemaa_elkoon/core/constants/custom_images.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/features/order_details/presentation/widgets/order_details_tap_hint.dart';
import 'package:asemaa_elkoon/features/service_request/domain/entities/elevator_entity.dart';
import 'package:asemaa_elkoon/features/service_request/presentation/widgets/elevator_card.dart';
import 'package:asemaa_elkoon/features/service_request/presentation/widgets/elevator_card_mode.dart';
import 'package:asemaa_elkoon/features/service_request/presentation/widgets/section_header.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';

class OrderDetailsElevatorSection extends StatelessWidget {
  final ElevatorEntity elevator;
  final bool allowElevatorNumberSelection;
  final String? selectedNumber;
  final bool showUserInfoOnElevatorTap;
  final VoidCallback? onTap;

  const OrderDetailsElevatorSection({
    super.key,
    required this.elevator,
    required this.allowElevatorNumberSelection,
    required this.selectedNumber,
    required this.showUserInfoOnElevatorTap,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(svgIcon: Images.location, title: loc.elevator_section),
        SizedBox(height: SizeConfig.h(10)),
        ElevatorCard(
          elevator: elevator,
          mode: ElevatorCardMode.readOnly,
          allowNumberSelection: allowElevatorNumberSelection,
          selectedNumber: selectedNumber,
          onNumberSelected: null,
          onTap: showUserInfoOnElevatorTap ? onTap : null,
        ),
        if (showUserInfoOnElevatorTap) ...[
          SizedBox(height: SizeConfig.h(6)),
          OrderDetailsTapHint(label: loc.tap_to_view_client),
        ],
      ],
    );
  }
}
