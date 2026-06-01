import 'package:asemaa_elkoon/features/admin_app/presentation/utils/order_status_ext.dart';
import 'package:asemaa_elkoon/features/home/domain/entities/order_entity.dart';
import 'package:asemaa_elkoon/features/order_details/domain/entities/order_details_entity.dart';
import 'package:asemaa_elkoon/features/order_details/presentation/utils/order_details_status_ui.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';

String technicianOrderStatusLabel(OrderStatus status, AppLocalizations loc) {
  if (status == OrderStatus.assigned) {
    return loc.status_new;
  }
  return status.badgeLabel(loc);
}

String technicianOrderDetailsStatusLabel(
  OrderDetailsStatus status,
  AppLocalizations loc,
) {
  if (status == OrderDetailsStatus.assigned) {
    return loc.status_new;
  }
  return status.badgeLabel(loc);
}
