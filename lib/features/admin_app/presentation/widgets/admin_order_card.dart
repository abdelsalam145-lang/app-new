import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/constants/theme/app_button_styles.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/core/localization/presentation/cubit/language_cubit.dart';
import 'package:asemaa_elkoon/features/admin_app/domain/entities/admin_order_entity.dart';
import 'package:asemaa_elkoon/features/admin_app/presentation/utils/order_status_ext.dart';
import 'package:asemaa_elkoon/features/home/domain/entities/order_entity.dart';
import 'package:asemaa_elkoon/features/home/presentation/widgets/request_card_widgets/request_card_category_icon.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

class AdminOrderCard extends StatelessWidget {
  final AdminOrderEntity order;
  final bool isProcessing;
  final VoidCallback onAccept;
  final VoidCallback onReject;
  final VoidCallback onAssignWorker;

  const AdminOrderCard({
    super.key,
    required this.order,
    required this.isProcessing,
    required this.onAccept,
    required this.onReject,
    required this.onAssignWorker,
  });

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final locale = context.select(
      (LanguageCubit c) => c.state.locale.languageCode,
    );

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(SizeConfig.w(16)),
        border: Border.all(color: order.status.colors.$1),
        boxShadow: [
          BoxShadow(
            color: order.status.colors.$1.withValues(alpha: 0.35),
            blurRadius: SizeConfig.w(8),
            offset: Offset(0, SizeConfig.h(2)),
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.all(SizeConfig.w(16)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _OrderCardHeader(order: order, loc: loc),
            SizedBox(height: SizeConfig.h(8)),
            Text(
              order.desc,
              style: CustomFont.cairoBold(
                fontSize: SizeConfig.h(15),
                color: AppColors.onSurfaceColor,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            if (order.note != null && order.note!.isNotEmpty) ...[
              SizedBox(height: SizeConfig.h(4)),
              Text(
                order.note!,
                style: CustomFont.cairoRegular(
                  fontSize: SizeConfig.h(13),
                  color: AppColors.mutedTextColor,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
            if (order.technicianId != null) ...[
              SizedBox(height: SizeConfig.h(8)),
              _IconRow(
                icon: Icons.engineering_outlined,
                text: loc.manager_assigned_technician(
                  order.technicianId.toString(),
                ),
              ),
            ],
            SizedBox(height: SizeConfig.h(12)),
            const Divider(height: 1, color: AppColors.dividerColor),
            SizedBox(height: SizeConfig.h(12)),
            _IconRow(
              icon: Icons.access_time_rounded,
              text: _formatDateTime(order.createdAt, locale),
            ),
            SizedBox(height: SizeConfig.h(16)),
            if (isProcessing)
              const Center(child: CircularProgressIndicator())
            else ...[
              _AssignWorkerButton(
                label: loc.manager_assign_technician,
                onPressed: onAssignWorker,
              ),
              SizedBox(height: SizeConfig.h(10)),
              _ActionButtons(loc: loc, onAccept: onAccept, onReject: onReject),
            ],
          ],
        ),
      ),
    );
  }

  String _formatDateTime(DateTime? dt, String locale) {
    if (dt == null) return '-';
    final date = DateFormat('dd MMM yyyy', locale).format(dt);
    final time = DateFormat('hh:mm a', locale).format(dt);
    return '$date _ $time';
  }
}

class _OrderCardHeader extends StatelessWidget {
  final AdminOrderEntity order;
  final AppLocalizations loc;

  const _OrderCardHeader({required this.order, required this.loc});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        RequestCardCategoryIcon(
          category: order.desc,
          imageUrl: order.categoryImage,
        ),
        SizedBox(width: SizeConfig.w(12)),
        Expanded(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                loc.manager_order_number(order.id.toString().padLeft(4, '0')),
                style: CustomFont.cairoMedium(
                  fontSize: SizeConfig.h(12),
                  color: AppColors.mutedTextColor,
                ),
              ),
              _StatusChip(status: order.status, loc: loc),
            ],
          ),
        ),
      ],
    );
  }
}

class _StatusChip extends StatelessWidget {
  final OrderStatus status;
  final AppLocalizations loc;

  const _StatusChip({required this.status, required this.loc});

  @override
  Widget build(BuildContext context) {
    final (bg, fg) = status.colors;
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: SizeConfig.w(10),
        vertical: SizeConfig.h(3),
      ),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(SizeConfig.w(999)),
      ),
      child: Text(
        status.label(loc),
        style: CustomFont.cairoBold(fontSize: SizeConfig.h(11), color: fg),
      ),
    );
  }
}

class _IconRow extends StatelessWidget {
  final IconData icon;
  final String text;

  const _IconRow({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: SizeConfig.w(16), color: AppColors.mutedTextColor),
        SizedBox(width: SizeConfig.w(6)),
        Expanded(
          child: Text(
            text,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: CustomFont.cairoRegular(
              fontSize: SizeConfig.h(13),
              color: AppColors.mutedTextColor,
            ),
          ),
        ),
      ],
    );
  }
}

class _AssignWorkerButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;

  const _AssignWorkerButton({required this.label, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton.icon(
        onPressed: onPressed,
        icon: Icon(
          Icons.engineering_rounded,
          size: SizeConfig.w(16),
          color: AppColors.primaryColor,
        ),
        label: Text(
          label,
          style: CustomFont.cairoBold(
            fontSize: SizeConfig.h(14),
            color: AppColors.primaryColor,
          ),
        ),
        style: OutlinedButton.styleFrom(
          padding: EdgeInsets.symmetric(vertical: SizeConfig.h(12)),
          side: const BorderSide(color: AppColors.primaryColor),
          shape: AppButtonStyles.roundedShape(),
        ),
      ),
    );
  }
}

class _ActionButtons extends StatelessWidget {
  final AppLocalizations loc;
  final VoidCallback onAccept;
  final VoidCallback onReject;

  const _ActionButtons({
    required this.loc,
    required this.onAccept,
    required this.onReject,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: OutlinedButton.icon(
            onPressed: onReject,
            icon: Icon(
              Icons.cancel_outlined,
              size: SizeConfig.w(16),
              color: AppColors.dangerColor,
            ),
            label: Text(
              loc.manager_reject_order,
              style: CustomFont.cairoBold(
                fontSize: SizeConfig.h(14),
                color: AppColors.dangerColor,
              ),
            ),
            style: OutlinedButton.styleFrom(
              padding: EdgeInsets.symmetric(vertical: SizeConfig.h(12)),
              side: const BorderSide(color: AppColors.dangerColor),
              shape: AppButtonStyles.roundedShape(),
            ),
          ),
        ),
        SizedBox(width: SizeConfig.w(10)),
        Expanded(
          child: ElevatedButton.icon(
            onPressed: onAccept,
            icon: Icon(
              Icons.check_circle_outline_rounded,
              size: SizeConfig.w(16),
              color: Colors.white,
            ),
            label: Text(
              loc.manager_accept_order,
              style: CustomFont.cairoBold(
                fontSize: SizeConfig.h(14),
                color: Colors.white,
              ),
            ),
            style: ElevatedButton.styleFrom(
              padding: EdgeInsets.symmetric(vertical: SizeConfig.h(12)),
              backgroundColor: AppColors.primaryColor,
              elevation: 0,
              shape: AppButtonStyles.roundedShape(),
            ),
          ),
        ),
      ],
    );
  }
}
