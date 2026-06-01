import 'package:asemaa_elkoon/core/constants/custom_images.dart';
import 'package:asemaa_elkoon/features/auth/domain/entities/city_entity.dart';
import 'package:asemaa_elkoon/features/service_request/presentation/cubit/service_request_cubit.dart';
import 'package:asemaa_elkoon/features/service_request/presentation/cubit/service_request_state.dart';
import 'package:asemaa_elkoon/features/service_request/presentation/widgets/elevator_form/show_elevator_form.dart';
import 'package:asemaa_elkoon/features/service_request/presentation/widgets/elevator_card.dart';
import 'package:asemaa_elkoon/features/service_request/presentation/widgets/elevator_city_dropdown.dart';
import 'package:asemaa_elkoon/features/service_request/presentation/widgets/elevator_card_mode.dart';
import 'package:asemaa_elkoon/features/service_request/presentation/widgets/elevator_form_widgets/outlined_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/helper/size_helper.dart';
import '../../../../../l10n/generated/app_localizations.dart';

import 'elevator_list_view.dart';
import 'section_header.dart';

class ElevatorSelectionSection extends StatelessWidget {
  final UserCity initialCity;
  final bool showMaintenanceCoveredBadge;

  const ElevatorSelectionSection({
    super.key,
    required this.initialCity,
    this.showMaintenanceCoveredBadge = false,
  });

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(svgIcon: Images.location, title: loc.elevator_section),
        SizedBox(height: SizeConfig.h(16)),
        BlocBuilder<ServiceRequestCubit, ServiceRequestState>(
          buildWhen: (previous, current) {
            return previous.selectedCity != current.selectedCity ||
                previous.hasLoadedOnce != current.hasLoadedOnce;
          },
          builder: (context, state) {
            final currentCity = state.hasLoadedOnce
                ? UserCity.tryFromApi(state.selectedCity) ?? initialCity
                : initialCity;

            return ElevatorCityDropdown(
              value: currentCity,
              onChanged: (city) {
                if (city != null) {
                  context.read<ServiceRequestCubit>().filterByCity(
                    city.apiValue,
                  );
                }
              },
            );
          },
        ),
        SizedBox(height: SizeConfig.h(16)),
        BlocBuilder<ServiceRequestCubit, ServiceRequestState>(
          buildWhen: (previous, current) {
            return previous.elevators != current.elevators ||
                previous.selectedCity != current.selectedCity ||
                previous.selectedElevator != current.selectedElevator ||
                previous.isLoading != current.isLoading;
          },
          builder: (context, state) {
            if (state.isLoading && !state.hasLoadedOnce) {
              return const Center(child: CircularProgressIndicator());
            }

            return ElevatorListView(
              elevators: state.filteredElevators,
              emptyMessage: loc.no_saved_elevators,
              itemBuilder: (context, elevator) => ElevatorCard(
                elevator: elevator,
                isSelected: state.selectedElevator?.id == elevator.id,
                mode: ElevatorCardMode.selectable,
                allowNumberSelection: true,
                showMaintenanceCoveredBadge: showMaintenanceCoveredBadge,
                selectedNumber: state.selectedElevator?.id == elevator.id
                    ? state.selectedElevatorNumber
                    : null,
                onNumberSelected: context
                    .read<ServiceRequestCubit>()
                    .selectElevatorNumber,
                onTap: () => context.read<ServiceRequestCubit>().selectElevator(
                  elevator,
                ),
              ),
            );
          },
        ),
        SizedBox(height: SizeConfig.h(12)),
        BlocBuilder<ServiceRequestCubit, ServiceRequestState>(
          buildWhen: (previous, current) {
            return previous.selectedCity != current.selectedCity ||
                previous.hasLoadedOnce != current.hasLoadedOnce;
          },
          builder: (context, state) {
            final currentCity = state.hasLoadedOnce
                ? UserCity.tryFromApi(state.selectedCity) ?? initialCity
                : initialCity;

            return DashedBorderButton(
              label: loc.add_new_elevator,
              icon: Icons.add,
              onPressed: () => showElevatorFormBottomSheet(
                context: context,
                initialCity: currentCity.apiValue,
              ),
            );
          },
        ),
      ],
    );
  }
}
