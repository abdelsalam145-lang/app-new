import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/features/admin_app/presentation/utils/order_status_ext.dart';
import 'package:asemaa_elkoon/features/home/domain/entities/order_entity.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';

class RequestCardStatusBadge extends StatelessWidget {
  final OrderStatus status;
  final AppLocalizations loc;
  final String Function(OrderStatus status, AppLocalizations loc)? labelBuilder;

  const RequestCardStatusBadge({
    super.key,
    required this.status,
    required this.loc,
    this.labelBuilder,
  });

  @override
  Widget build(BuildContext context) {
    final (bg, fg) = status.colors;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: SizeConfig.w(10),
        vertical: SizeConfig.h(5),
      ),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(SizeConfig.w(20)),
      ),
      child: Text(
        labelBuilder?.call(status, loc) ?? status.badgeLabel(loc),
        style: CustomFont.cairoMedium(fontSize: SizeConfig.h(11), color: fg),
      ),
    );
  }
}
