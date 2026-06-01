import 'package:asemaa_elkoon/core/constants/custom_images.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/entities/technician_end_work_outcome.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/widgets/technician_status_choice_card.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';

class EndWorkStatusSection extends StatelessWidget {
  final TechnicianEndWorkOutcome? selectedOutcome;
  final ValueChanged<TechnicianEndWorkOutcome> onChanged;

  const EndWorkStatusSection({
    super.key,
    required this.selectedOutcome,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TechnicianStatusChoiceCard(
          label: loc.technician_status_complete,
          iconPath: Images.orderProgressCompleted,
          accentColor: AppColors.statusComplete,
          isSelected: selectedOutcome == TechnicianEndWorkOutcome.complete,
          onTap: () => onChanged(TechnicianEndWorkOutcome.complete),
        ),
        SizedBox(height: SizeConfig.h(12)),
        TechnicianStatusChoiceCard(
          label: loc.technician_status_not_complete,
          iconPath: Images.error,
          accentColor: AppColors.statusRejected,
          isSelected: selectedOutcome == TechnicianEndWorkOutcome.notComplete,
          onTap: () => onChanged(TechnicianEndWorkOutcome.notComplete),
        ),
        SizedBox(height: SizeConfig.h(12)),
        TechnicianStatusChoiceCard(
          label: loc.technician_status_need_spare_parts,
          iconPath: Images.spareParts,
          accentColor: AppColors.statusNeedSpareParts,
          isSelected:
              selectedOutcome == TechnicianEndWorkOutcome.needSpareParts,
          onTap: () => onChanged(TechnicianEndWorkOutcome.needSpareParts),
        ),
      ],
    );
  }
}
