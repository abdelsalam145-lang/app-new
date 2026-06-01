import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/features/admin_app/presentation/utils/order_status_ext.dart';
import 'package:asemaa_elkoon/features/home/domain/entities/order_entity.dart';
import 'package:asemaa_elkoon/features/manager_orders/domain/entities/manager_order_entity.dart';
import 'package:asemaa_elkoon/features/widgets/custom_appbar.dart';
import 'package:flutter/material.dart';

/// تقارير المدير — تُحسب عميليًا من الطلبات المحمّلة حاليًا (بلا خادم إضافي):
///  • توزيع حالات الطلبات
///  • أكثر المصاعد تكرارًا للطلبات/الأعطال
///  • أكثر قطع الغيار استهلاكًا (من حقل spare parts)
class ManagerReportsScreen extends StatelessWidget {
  const ManagerReportsScreen({super.key, required this.orders});

  final List<ManagerOrderEntity> orders;

  static Route<void> route(List<ManagerOrderEntity> orders) =>
      MaterialPageRoute(builder: (_) => ManagerReportsScreen(orders: orders));

  // وسوم الحالات بالعربية (نتفادى الاعتماد على l10n لميزة مستقلة).
  static const Map<OrderStatus, String> _statusLabels = {
    OrderStatus.pending: 'قيد المراجعة',
    OrderStatus.assigned: 'مُسند',
    OrderStatus.accepted: 'مقبول',
    OrderStatus.arrived: 'وصل الفني',
    OrderStatus.inProgress: 'قيد التنفيذ',
    OrderStatus.complete: 'مكتمل',
    OrderStatus.notComplete: 'غير مكتمل',
    OrderStatus.needSpareParts: 'بحاجة قطع غيار',
    OrderStatus.rejected: 'مرفوض',
    OrderStatus.cancelled: 'ملغي',
  };

  Map<OrderStatus, int> get _statusCounts {
    final map = <OrderStatus, int>{};
    for (final o in orders) {
      map[o.status] = (map[o.status] ?? 0) + 1;
    }
    return map;
  }

  /// أكثر المصاعد تكرارًا — مجمّعة حسب معرّف المصعد (elevatorUserId).
  List<MapEntry<int, int>> get _topElevators {
    final map = <int, int>{};
    for (final o in orders) {
      map[o.elevatorUserId] = (map[o.elevatorUserId] ?? 0) + 1;
    }
    final entries = map.entries.where((e) => e.value > 1).toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    return entries.take(8).toList();
  }

  /// أكثر قطع الغيار استهلاكًا — من حقل spareParts النصّي الحر.
  List<MapEntry<String, int>> get _topSpareParts {
    final map = <String, int>{};
    for (final o in orders) {
      final raw = o.spareParts?.trim();
      if (raw == null || raw.isEmpty) continue;
      for (final part in raw.split(RegExp(r'[،,\n/]+'))) {
        final name = part.trim();
        if (name.isEmpty) continue;
        map[name] = (map[name] ?? 0) + 1;
      }
    }
    final entries = map.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    return entries.take(10).toList();
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    final statusCounts = _statusCounts;
    final topElevators = _topElevators;
    final topParts = _topSpareParts;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        title: Text(
          'التقارير',
          style: CustomFont.cairoBold(
            fontSize: SizeConfig.h(18),
            color: AppColors.primaryColor,
          ),
        ),
      ),
      body: orders.isEmpty
          ? Center(
              child: Text('لا توجد بيانات كافية للتقارير',
                  style: CustomFont.cairoMedium(
                      fontSize: SizeConfig.h(14),
                      color: AppColors.mutedTextColor)),
            )
          : ListView(
              padding: EdgeInsets.symmetric(
                horizontal: SizeConfig.w(20),
                vertical: SizeConfig.h(16),
              ),
              children: [
                Text(
                  'محسوب من ${orders.length} طلبًا محمّلًا حاليًا.',
                  style: CustomFont.cairoRegular(
                      fontSize: SizeConfig.h(11),
                      color: AppColors.mutedTextColor),
                ),
                SizedBox(height: SizeConfig.h(16)),
                _Section(
                  title: 'توزيع حالات الطلبات',
                  child: Column(
                    children: [
                      for (final status in OrderStatus.values)
                        if ((statusCounts[status] ?? 0) > 0)
                          _StatusRow(
                            label: _statusLabels[status] ?? status.name,
                            count: statusCounts[status]!,
                            color: status.colors.$2,
                          ),
                    ],
                  ),
                ),
                SizedBox(height: SizeConfig.h(16)),
                _Section(
                  title: 'أكثر المصاعد تكرارًا للأعطال',
                  emptyText: 'لا يوجد مصعد متكرر بعد',
                  isEmpty: topElevators.isEmpty,
                  child: Column(
                    children: [
                      for (final e in topElevators)
                        _RankRow(
                          label: 'مصعد رقم ${e.key}',
                          value: '${e.value} طلب',
                        ),
                    ],
                  ),
                ),
                SizedBox(height: SizeConfig.h(16)),
                _Section(
                  title: 'أكثر قطع الغيار استهلاكًا',
                  emptyText: 'لم تُسجّل قطع غيار بعد',
                  isEmpty: topParts.isEmpty,
                  child: Column(
                    children: [
                      for (final p in topParts)
                        _RankRow(
                          label: p.key,
                          value: '${p.value}×',
                        ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({
    required this.title,
    required this.child,
    this.isEmpty = false,
    this.emptyText,
  });

  final String title;
  final Widget child;
  final bool isEmpty;
  final String? emptyText;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(SizeConfig.w(16)),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(SizeConfig.w(14)),
        border: Border.all(color: AppColors.cardBorderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: CustomFont.cairoBold(
                  fontSize: SizeConfig.h(15),
                  color: AppColors.primaryColor)),
          SizedBox(height: SizeConfig.h(12)),
          if (isEmpty)
            Text(emptyText ?? '—',
                style: CustomFont.cairoRegular(
                    fontSize: SizeConfig.h(12),
                    color: AppColors.mutedTextColor))
          else
            child,
        ],
      ),
    );
  }
}

class _StatusRow extends StatelessWidget {
  const _StatusRow(
      {required this.label, required this.count, required this.color});

  final String label;
  final int count;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: SizeConfig.h(5)),
      child: Row(
        children: [
          Container(
            width: SizeConfig.w(10),
            height: SizeConfig.w(10),
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          SizedBox(width: SizeConfig.w(10)),
          Expanded(
            child: Text(label,
                style: CustomFont.cairoMedium(fontSize: SizeConfig.h(13))),
          ),
          Text('$count',
              style: CustomFont.cairoBold(
                  fontSize: SizeConfig.h(14), color: AppColors.primaryColor)),
        ],
      ),
    );
  }
}

class _RankRow extends StatelessWidget {
  const _RankRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: SizeConfig.h(5)),
      child: Row(
        children: [
          Expanded(
            child: Text(label,
                style: CustomFont.cairoMedium(fontSize: SizeConfig.h(13)),
                maxLines: 1,
                overflow: TextOverflow.ellipsis),
          ),
          SizedBox(width: SizeConfig.w(8)),
          Text(value,
              style: CustomFont.cairoBold(
                  fontSize: SizeConfig.h(13), color: AppColors.primaryColor)),
        ],
      ),
    );
  }
}
