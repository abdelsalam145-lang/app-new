import 'package:asemaa_elkoon/core/constants/custom_images.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/features/service_request/domain/entities/elevator_entity.dart';
import 'package:asemaa_elkoon/features/service_request/presentation/widgets/elevator_card_mode.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CardHeader extends StatelessWidget {
  final ElevatorEntity elevator;
  final bool isSelected;
  final ElevatorCardMode mode;
  final VoidCallback? onEdit;
  final bool isEditable;

  const CardHeader({
    super.key,
    required this.elevator,
    required this.isSelected,
    required this.mode,
    this.onEdit,
    this.isEditable = true,
  });

  bool get _showsSelectionState => mode == ElevatorCardMode.selectable;
  bool get _showsEditAction =>
      mode == ElevatorCardMode.editable && onEdit != null && isEditable;

  String get _resolvedTitle => elevator.resolvedName;

  @override
  Widget build(BuildContext context) {
    final title = _resolvedTitle;
    final elevatorType = elevator.elevatorType?.trim() ?? '';
    final showType = elevatorType.isNotEmpty && elevatorType != title;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _IconBox(),
        SizedBox(width: SizeConfig.w(12)),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: CustomFont.cairoBold(
                  fontSize: SizeConfig.h(15),
                  color: AppColors.onSurfaceColor,
                ),
              ),
              if (showType) ...[
                SizedBox(height: SizeConfig.h(2)),
                Text(
                  elevatorType,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: CustomFont.cairoRegular(
                    fontSize: SizeConfig.h(12),
                    color: AppColors.mutedTextColor,
                  ),
                ),
              ],
            ],
          ),
        ),
        if (_showsEditAction) ...[
          SizedBox(width: SizeConfig.w(8)),
          SizedBox(width: SizeConfig.w(6)),
          _EditButton(onTap: onEdit!),
        ] else if (_showsSelectionState) ...[
          SizedBox(width: SizeConfig.w(8)),
          SizedBox(width: SizeConfig.w(6)),
          Icon(
            isSelected
                ? CupertinoIcons.checkmark_alt_circle_fill
                : CupertinoIcons.circle,
            color: isSelected
                ? AppColors.primaryColor
                : AppColors.secondaryColor.withValues(alpha: 0.85),
            size: SizeConfig.w(22),
          ),
        ],
      ],
    );
  }
}

class _IconBox extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: SizeConfig.w(42),
      height: SizeConfig.w(42),
      decoration: BoxDecoration(
        color: AppColors.primaryColor.withValues(alpha: 0.09),
        borderRadius: BorderRadius.circular(SizeConfig.w(12)),
      ),
      padding: EdgeInsets.all(SizeConfig.w(9)),
      child: SvgPicture.asset(
        Images.maintenanceType,
        colorFilter: const ColorFilter.mode(
          AppColors.primaryColor,
          BlendMode.srcIn,
        ),
      ),
    );
  }
}

class ElevatorBadgeChip extends StatelessWidget {
  final CardHeaderBadgeData data;
  const ElevatorBadgeChip({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: SizeConfig.w(9),
        vertical: SizeConfig.h(4),
      ),
      decoration: BoxDecoration(
        color: data.backgroundColor,
        borderRadius: BorderRadius.circular(SizeConfig.w(20)),
        border: Border.all(
          color: data.foregroundColor.withValues(alpha: 0.18),
          width: 0.8,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: SizeConfig.w(5),
            height: SizeConfig.w(5),
            decoration: BoxDecoration(
              color: data.foregroundColor,
              shape: BoxShape.circle,
            ),
          ),
          SizedBox(width: SizeConfig.w(5)),
          Text(
            data.label,
            style: CustomFont.cairoSemiBold(
              fontSize: SizeConfig.h(10),
              color: data.foregroundColor,
            ),
          ),
        ],
      ),
    );
  }
}

class CardHeaderBadgeData {
  final String label;
  final Color backgroundColor;
  final Color foregroundColor;

  const CardHeaderBadgeData({
    required this.label,
    required this.backgroundColor,
    required this.foregroundColor,
  });
}

class _EditButton extends StatelessWidget {
  final VoidCallback onTap;
  const _EditButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(SizeConfig.w(7)),
        decoration: BoxDecoration(
          color: const Color(0xFFF4F6FA),
          borderRadius: BorderRadius.circular(SizeConfig.w(10)),
          border: Border.all(color: AppColors.cardBorderColor),
        ),
        child: Icon(
          CupertinoIcons.pencil,
          size: SizeConfig.w(16),
          color: AppColors.primaryColor,
        ),
      ),
    );
  }
}
