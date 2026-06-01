import 'package:asemaa_elkoon/features/home/presentation/widgets/request_card.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/entities/technician_order_entity.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/utils/technician_order_to_request_card_mapper.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/utils/technician_status_label.dart';
import 'package:flutter/material.dart';

class TechnicianOrderCard extends StatelessWidget {
  final TechnicianOrderEntity order;
  final VoidCallback onTap;

  const TechnicianOrderCard({
    super.key,
    required this.order,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return RequestCard(
      order: order.toRequestCardOrder(),
      onTap: onTap,
      statusLabelBuilder: technicianOrderStatusLabel,
    );
  }
}
