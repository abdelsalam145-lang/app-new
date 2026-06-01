import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/features/home/domain/entities/order_entity.dart';
import 'package:asemaa_elkoon/features/home/presentation/widgets/home_orders_skeleton.dart';
import 'package:asemaa_elkoon/features/home/presentation/widgets/request_card.dart';
import 'package:asemaa_elkoon/features/order_details/presentation/screens/order_details_screen.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';

class HomeOrdersSection extends StatelessWidget {
  final List<OrderEntity>? orders;
  final VoidCallback? onViewAll;

  const HomeOrdersSection({super.key, this.orders, this.onViewAll});

  @override
  Widget build(BuildContext context) {
    if (orders != null && orders!.isEmpty) return const SizedBox.shrink();

    final loc = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              loc.my_requests,
              style: CustomFont.cairoBold(
                fontSize: SizeConfig.h(18),
                color: Colors.black87,
              ),
            ),
            TextButton(
              onPressed: onViewAll,
              style: TextButton.styleFrom(
                padding: EdgeInsets.zero,
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              child: Text(
                loc.view_requests,
                style: CustomFont.cairoBold(
                  fontSize: SizeConfig.h(14),
                  color: AppColors.primaryColor,
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: SizeConfig.h(14)),
        if (orders == null)
          const HomeOrdersSkeleton()
        else
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: orders!.length,
            separatorBuilder: (_, _) => SizedBox(height: SizeConfig.h(12)),
            itemBuilder: (_, i) => RequestCard(
              order: orders![i],
              onTap: () {
                Navigator.of(
                  context,
                ).push(OrderDetailsScreen.route(orderId: orders![i].id));
              },
            ),
          ),
      ],
    );
  }
}
