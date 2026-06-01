import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/features/order_details/presentation/widgets/order_details_section_card.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class InfoGridItem {
  final String label;
  final String value;

  const InfoGridItem({required this.label, required this.value});
}

class InfoGridRow extends StatelessWidget {
  final List<InfoGridItem> items;

  const InfoGridRow({super.key, required this.items})
    : assert(items.length > 0, 'InfoGridRow expects at least 1 item');

  @override
  Widget build(BuildContext context) {
    return OrderDetailsSectionCard(
      padding: EdgeInsets.symmetric(
        horizontal: SizeConfig.w(18),
        vertical: SizeConfig.h(20),
      ),
      child: IntrinsicHeight(
        child: Row(
          children: [
            for (var index = 0; index < items.length; index++) ...[
              Expanded(child: _InfoGridCell(item: items[index])),
              if (index != items.length - 1)
                Container(
                  width: SizeConfig.w(1),
                  margin: EdgeInsets.symmetric(horizontal: SizeConfig.w(14)),
                  color: Colors.grey.shade200,
                ),
            ],
          ],
        ),
      ),
    );
  }
}

class _InfoGridCell extends StatelessWidget {
  final InfoGridItem item;

  const _InfoGridCell({required this.item});

  @override
  Widget build(BuildContext context) {
    final valueColor = CupertinoColors.systemGrey.resolveFrom(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          item.label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          textAlign: TextAlign.center,
          style: CustomFont.cairoBold(
            fontSize: SizeConfig.h(15),
            color: Colors.black87,
          ),
        ),
        SizedBox(height: SizeConfig.h(8)),
        Text(
          item.value.trim().isEmpty ? '-' : item.value,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          textAlign: TextAlign.center,
          style: CustomFont.cairoMedium(
            fontSize: SizeConfig.h(14),
            color: valueColor,
          ),
        ),
      ],
    );
  }
}
