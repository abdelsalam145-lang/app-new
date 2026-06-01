import 'package:asemaa_elkoon/features/service_request/presentation/cubit/service_request_cubit.dart';
import 'package:asemaa_elkoon/features/service_request/presentation/cubit/service_request_state.dart';
import 'package:asemaa_elkoon/features/widgets/custom_elvated_button.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ElevatorSaveButton extends StatelessWidget {
  final bool isEditing;
  final VoidCallback onPressed;

  const ElevatorSaveButton({
    super.key,
    required this.isEditing,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    return BlocBuilder<ServiceRequestCubit, ServiceRequestState>(
      buildWhen: (prev, curr) => prev.isSavingElevator != curr.isSavingElevator,
      builder: (_, state) => CustomButton(
        text: isEditing ? loc.save_changes : loc.save_elevator,
        isLoading: state.isSavingElevator,
        onPressed: onPressed,
      ),
    );
  }
}
