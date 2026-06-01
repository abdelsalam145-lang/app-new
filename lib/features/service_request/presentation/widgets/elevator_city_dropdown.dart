import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/features/auth/domain/entities/city_entity.dart';
import 'package:asemaa_elkoon/features/widgets/app_field_styles.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ElevatorCityDropdown extends StatelessWidget {
  final UserCity? value;
  final ValueChanged<UserCity?> onChanged;

  const ElevatorCityDropdown({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(loc.city, style: AppFieldStyles.title()),
        SizedBox(height: SizeConfig.h(8)),
        Row(
          children: [
            _CityChip(
              label: loc.mecca,
              isSelected: value == UserCity.makkah,
              onTap: () => onChanged(UserCity.makkah),
            ),
            SizedBox(width: SizeConfig.w(10)),
            _CityChip(
              label: loc.jeddah,
              isSelected: value == UserCity.jeddah,
              onTap: () => onChanged(UserCity.jeddah),
            ),
          ],
        ),
      ],
    );
  }
}

class _CityChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _CityChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeOut,
          height: SizeConfig.h(56),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.babyblue : Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isSelected
                  ? AppColors.primaryColor
                  : AppColors.cardBorderColor,
              width: isSelected ? 1.5 : 1.0,
            ),
            boxShadow: [
              BoxShadow(
                color: isSelected
                    ? AppColors.primaryColor.withValues(alpha: 0.08)
                    : Colors.black.withValues(alpha: 0.03),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 160),
                child: isSelected
                    ? Padding(
                        key: const ValueKey('check'),
                        padding: EdgeInsetsDirectional.only(
                          end: SizeConfig.w(6),
                        ),
                        child: Icon(
                          CupertinoIcons.checkmark_circle_fill,
                          size: SizeConfig.w(16),
                          color: AppColors.primaryColor,
                        ),
                      )
                    : const SizedBox.shrink(key: ValueKey('empty')),
              ),
              Text(
                label,
                style: isSelected
                    ? CustomFont.cairoBold(
                        fontSize: SizeConfig.h(14),
                        color: AppColors.primaryColor,
                      )
                    : CustomFont.cairoRegular(
                        fontSize: SizeConfig.h(14),
                        color: AppColors.mutedTextColor,
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
