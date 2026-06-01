import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/features/service_request/domain/entities/elevator_entity.dart';
import 'package:asemaa_elkoon/features/service_request/presentation/widgets/elevator_card_mode.dart';
import 'package:asemaa_elkoon/features/service_request/presentation/widgets/elevator_card_widgets/card_action_button.dart';
import 'package:asemaa_elkoon/features/service_request/presentation/widgets/elevator_card_widgets/card_address_row.dart';
import 'package:asemaa_elkoon/features/service_request/presentation/widgets/elevator_card_widgets/card_data_strip.dart';
import 'package:asemaa_elkoon/features/service_request/presentation/widgets/elevator_card_widgets/card_header.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';

class ElevatorCard extends StatelessWidget {
  final ElevatorEntity elevator;
  final bool isSelected;
  final VoidCallback? onTap;
  final ElevatorCardMode mode;
  final bool isEditable;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;

  final bool allowNumberSelection;
  final String? selectedNumber;
  final ValueChanged<String>? onNumberSelected;
  final bool showMaintenanceCoveredBadge;

  const ElevatorCard({
    super.key,
    required this.elevator,
    this.isSelected = false,
    this.onTap,
    this.mode = ElevatorCardMode.selectable,
    this.allowNumberSelection = false,
    this.selectedNumber,
    this.onNumberSelected,
    this.isEditable = true,
    this.onEdit,
    this.onDelete,
    this.showMaintenanceCoveredBadge = false,
  });

  bool get _isSelectable => mode == ElevatorCardMode.selectable;
  bool get _showsActionButtons => mode == ElevatorCardMode.actionButtons;
  bool get _showsSelectedState => _isSelectable && isSelected;
  bool get _showsAddress => elevator.hasAddress;
  bool get _showsDataStrip =>
      elevator.sanitizedElevatorNumbers.isNotEmpty ||
      elevator.normalizedCity != null;

  List<CardHeaderBadgeData> _buildBadges(AppLocalizations loc) {
    final badges = <CardHeaderBadgeData>[];

    if (showMaintenanceCoveredBadge && elevator.hasActiveElevator) {
      badges.add(
        CardHeaderBadgeData(
          label: loc.maintenance_covered,
          backgroundColor: AppColors.statusCompleteBg,
          foregroundColor: AppColors.statusComplete,
        ),
      );
    }

    if (!elevator.isActive) {
      badges.add(
        CardHeaderBadgeData(
          label: loc.inactive,
          backgroundColor: AppColors.statusRejectedBg,
          foregroundColor: AppColors.statusRejected,
        ),
      );
    }

    return List<CardHeaderBadgeData>.unmodifiable(badges);
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final badges = _buildBadges(loc);
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
        padding: EdgeInsets.all(SizeConfig.w(16)),
        decoration: BoxDecoration(
          color: _showsSelectedState
              ? AppColors.babyblue.withValues(alpha: 0.38)
              : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: _showsSelectedState
                ? AppColors.primaryColor.withValues(alpha: 0.22)
                : AppColors.cardBorderColor.withValues(alpha: 0.82),
            width: 1.1,
          ),
          boxShadow: [
            BoxShadow(
              color: _showsSelectedState
                  ? AppColors.primaryColor.withValues(alpha: 0.10)
                  : Colors.black.withValues(alpha: 0.035),
              blurRadius: _showsSelectedState ? 24 : 18,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CardHeader(
              elevator: elevator,
              isSelected: isSelected,
              mode: mode,
              onEdit: onEdit,
              isEditable: isEditable,
            ),
            if (_showsAddress) ...[
              SizedBox(height: SizeConfig.h(8)),
              CardAddressRow(address: elevator.address.trim()),
            ],
            if (badges.isNotEmpty) ...[
              SizedBox(height: SizeConfig.h(8)),
              Wrap(
                spacing: SizeConfig.w(6),
                runSpacing: SizeConfig.h(5),
                children: badges
                    .map((b) => ElevatorBadgeChip(data: b))
                    .toList(),
              ),
            ],
            if (_showsDataStrip) ...[
              SizedBox(height: SizeConfig.h(10)),
              Divider(
                height: 1,
                thickness: 0.8,
                color: AppColors.cardBorderColor.withValues(alpha: 0.5),
              ),
              SizedBox(height: SizeConfig.h(10)),
              DataStrip(
                elevator: elevator,
                allowNumberSelection: allowNumberSelection,
                selectedNumber: selectedNumber,
                onNumberSelected: onNumberSelected,
              ),
            ],
            if (_showsActionButtons && isEditable) ...[
              SizedBox(height: SizeConfig.h(14)),
              ActionButtons(onEdit: onEdit, onDelete: onDelete),
            ],
          ],
        ),
      ),
    );
  }
}
