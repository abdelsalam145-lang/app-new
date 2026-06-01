import 'package:asemaa_elkoon/features/home/presentation/widgets/request_card.dart';
import 'package:asemaa_elkoon/features/manager_orders/domain/entities/manager_order_entity.dart';
import 'package:asemaa_elkoon/features/manager_orders/presentation/utils/manager_order_to_request_card_mapper.dart';
import 'package:flutter/material.dart';

class ManagerOrderCard extends StatelessWidget {
  final ManagerOrderEntity order;
  final VoidCallback onTap;

  const ManagerOrderCard({super.key, required this.order, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return RequestCard(order: order.toRequestCardOrder(), onTap: onTap);
  }
}
