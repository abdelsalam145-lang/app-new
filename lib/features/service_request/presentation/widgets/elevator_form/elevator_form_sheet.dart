import 'dart:async';

import 'package:asemaa_elkoon/core/error/app_error_messages.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/core/widgets/snack_bar/app_snack_bar.dart';
import 'package:asemaa_elkoon/features/service_request/domain/entities/elevator_entity.dart';
import 'package:asemaa_elkoon/features/service_request/presentation/cubit/service_request_cubit.dart';
import 'package:asemaa_elkoon/features/service_request/presentation/cubit/service_request_state.dart';
import 'package:asemaa_elkoon/features/service_request/presentation/widgets/elevator_form/elevator_form_body.dart';
import 'package:asemaa_elkoon/features/service_request/presentation/widgets/elevator_form/elevator_form_controller.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ElevatorFormSheet extends StatefulWidget {
  final String? initialCity;
  final ElevatorEntity? elevator;

  const ElevatorFormSheet({super.key, this.initialCity, this.elevator});

  bool get isEditing => elevator?.id != null;

  @override
  State<ElevatorFormSheet> createState() => _ElevatorFormSheetState();
}

class _ElevatorFormSheetState extends State<ElevatorFormSheet> {
  late final ElevatorFormController _controller;
  final _formKey = GlobalKey<FormState>();
  StreamSubscription<ServiceRequestEffect>? _effectsSub;

  @override
  void initState() {
    super.initState();
    _controller = ElevatorFormController();
    _controller.seed(widget.elevator, widget.initialCity);
    _effectsSub = context.read<ServiceRequestCubit>().effects.listen(_onEffect);
  }

  @override
  void dispose() {
    _effectsSub?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _onEffect(ServiceRequestEffect effect) {
    if (!mounted) return;

    if (effect is ServiceRequestOperationFailed) {
      final isElevatorOp =
          effect.operation == ServiceRequestOperation.createElevator ||
          effect.operation == ServiceRequestOperation.updateElevator;
      if (isElevatorOp) {
        AppSnackBar.error(context, effect.message);
      }
      return;
    }

    if (effect is ElevatorSavedSuccessfully) {
      final loc = AppLocalizations.of(context)!;
      final message = effect.operation == ServiceRequestOperation.updateElevator
          ? loc.elevator_updated_success
          : loc.elevator_saved_success;
      AppSnackBar.success(context, message);
      Navigator.of(context).pop();
    }
  }

  Future<void> _save() async {
    final operation = widget.isEditing ? 'UpdateElevator' : 'CreateElevator';
    debugPrint('[$operation] Save tapped');

    if (!_formKey.currentState!.validate()) {
      debugPrint(
        '[$operation] Blocked by form validation. Required fields: city, at least one elevator number, and a valid location.',
      );
      return;
    }
    if (_controller.selectedCity == null) {
      debugPrint('[$operation] Blocked -> missing required field: city.');
      return;
    }

    final cubit = context.read<ServiceRequestCubit>();
    final coordsOk = await _controller.resolveCoordinates();
    if (!coordsOk) {
      debugPrint(
        '[$operation] Blocked -> missing required location. addressPresent=${_controller.address.trim().isNotEmpty}, lat=${_controller.lat}, lng=${_controller.lng}',
      );
      if (!mounted) return;
      AppSnackBar.error(
        context,
        AppErrorMessages.resolve(AppErrorMessageKey.pickLocationOnMap),
      );
      return;
    }

    final params = _controller.buildParams();
    debugPrint('[$operation] Required fields -> ${params.requiredFieldsLog}');
    debugPrint('[$operation] Optional fields -> ${params.optionalFieldsLog}');

    widget.isEditing
        ? await cubit.updateElevator(widget.elevator!.id!, params)
        : await cubit.addNewElevator(params);
  }

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.9,
      minChildSize: 0.55,
      maxChildSize: 0.95,
      builder: (_, scrollController) => Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(SizeConfig.w(28)),
          ),
        ),
        child: Form(
          key: _formKey,
          child: ElevatorFormBody(
            controller: _controller,
            scrollController: scrollController,
            isEditing: widget.isEditing,
            onSave: _save,
          ),
        ),
      ),
    );
  }
}
