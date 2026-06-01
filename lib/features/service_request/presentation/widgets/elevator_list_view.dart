import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/features/service_request/domain/entities/elevator_entity.dart';
import 'package:flutter/material.dart';

import 'empty_elevators_placeholder.dart';

class ElevatorListView extends StatelessWidget {
  final List<ElevatorEntity> elevators;
  final String emptyMessage;
  final Widget Function(BuildContext context, ElevatorEntity elevator)
  itemBuilder;

  const ElevatorListView({
    super.key,
    required this.elevators,
    required this.emptyMessage,
    required this.itemBuilder,
  });

  @override
  Widget build(BuildContext context) {
    if (elevators.isEmpty) {
      return EmptyElevatorsPlaceholder(message: emptyMessage);
    }

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: elevators.length,
      separatorBuilder: (_, _) => SizedBox(height: SizeConfig.h(12)),
      itemBuilder: (_, index) => itemBuilder(context, elevators[index]),
    );
  }
}
