import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/core/services/places_service.dart';
import 'package:flutter/material.dart';

class LocationSuggestionsList extends StatelessWidget {
  final bool isLoading;
  final List<PlacePrediction> suggestions;
  final void Function(PlacePrediction) onSelect;

  const LocationSuggestionsList({
    super.key,
    required this.isLoading,
    required this.suggestions,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(maxHeight: SizeConfig.h(220)),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(SizeConfig.w(12)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.10),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: isLoading || suggestions.isEmpty
          ? Padding(
              padding: EdgeInsets.all(SizeConfig.w(20)),
              child: Center(
                child: SizedBox(
                  width: SizeConfig.w(20),
                  height: SizeConfig.w(20),
                  child: const CircularProgressIndicator(
                    strokeWidth: 2,
                    color: AppColors.primaryColor,
                  ),
                ),
              ),
            )
          : ListView.separated(
              shrinkWrap: true,
              padding: EdgeInsets.symmetric(vertical: SizeConfig.h(4)),
              itemCount: suggestions.length,
              separatorBuilder: (_, _) =>
                  Divider(height: 1, color: AppColors.dividerColor),
              itemBuilder: (_, i) => _SuggestionTile(
                suggestion: suggestions[i],
                onSelect: onSelect,
              ),
            ),
    );
  }
}

class _SuggestionTile extends StatelessWidget {
  final PlacePrediction suggestion;
  final void Function(PlacePrediction) onSelect;

  const _SuggestionTile({required this.suggestion, required this.onSelect});

  @override
  Widget build(BuildContext context) {
    final title = suggestion.mainText.isNotEmpty
        ? suggestion.mainText
        : suggestion.description;

    return InkWell(
      onTap: () => onSelect(suggestion),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: SizeConfig.w(14),
          vertical: SizeConfig.h(10),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Icon(
              Icons.location_on_outlined,
              size: SizeConfig.w(18),
              color: AppColors.primaryColor,
            ),
            SizedBox(width: SizeConfig.w(10)),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    title,
                    style: CustomFont.cairoMedium(
                      fontSize: SizeConfig.h(13),
                      color: Colors.black87,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (suggestion.secondaryText.isNotEmpty) ...[
                    SizedBox(height: SizeConfig.h(2)),
                    Text(
                      suggestion.secondaryText,
                      style: CustomFont.cairoRegular(
                        fontSize: SizeConfig.h(11),
                        color: AppColors.mutedTextColor,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
