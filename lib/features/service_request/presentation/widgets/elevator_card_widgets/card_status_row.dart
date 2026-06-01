import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/features/service_request/domain/entities/elevator_entity.dart';
import 'package:asemaa_elkoon/features/service_request/presentation/widgets/elevator_card_widgets/card_tag.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';

class StatusRow extends StatelessWidget {
  final ElevatorEntity elevator;
  final bool showMaintenanceCoveredBadge;

  const StatusRow({
    super.key,
    required this.elevator,
    this.showMaintenanceCoveredBadge = false,
  });

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final tags = <Widget>[];

    if (showMaintenanceCoveredBadge && elevator.hasActiveElevator) {
      tags.add(
        Tag(text: loc.maintenance_covered, color: AppColors.statusComplete),
      );
    }

    if (!elevator.isActive) {
      tags.add(Tag(text: loc.inactive, color: AppColors.statusRejected));
    }

    return Wrap(
      spacing: SizeConfig.w(8),
      runSpacing: SizeConfig.h(6),
      children: tags,
    );
  }
}
