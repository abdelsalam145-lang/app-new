import 'package:asemaa_elkoon/features/service_request/domain/entities/elevator_entity.dart';
import 'package:asemaa_elkoon/features/service_request/presentation/cubit/service_request_cubit.dart';
import 'package:asemaa_elkoon/features/service_request/presentation/widgets/elevator_form/elevator_form_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

Future<void> showElevatorFormBottomSheet({
  required BuildContext context,
  String? initialCity,
  ElevatorEntity? elevator,
}) {
  return showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => BlocProvider.value(
      value: context.read<ServiceRequestCubit>(),
      child: ElevatorFormSheet(initialCity: initialCity, elevator: elevator),
    ),
  );
}
