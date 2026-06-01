import 'dart:async';

import 'package:asemaa_elkoon/core/constants/custom_images.dart';
import 'package:asemaa_elkoon/core/di/injection_container.dart' as di;
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/core/widgets/snack_bar/app_snack_bar.dart';
import 'package:asemaa_elkoon/features/auth/domain/entities/city_entity.dart';
import 'package:asemaa_elkoon/features/auth/domain/entities/user_entity.dart';
import 'package:asemaa_elkoon/features/service_request/presentation/cubit/service_request_cubit.dart';
import 'package:asemaa_elkoon/features/service_request/presentation/cubit/service_request_state.dart';
import 'package:asemaa_elkoon/features/service_request/presentation/widgets/elevator_card.dart';
import 'package:asemaa_elkoon/features/service_request/presentation/widgets/elevator_card_mode.dart';
import 'package:asemaa_elkoon/features/service_request/presentation/widgets/elevator_city_dropdown.dart';
import 'package:asemaa_elkoon/features/service_request/presentation/widgets/elevator_form/show_elevator_form.dart';
import 'package:asemaa_elkoon/features/service_request/presentation/widgets/elevator_form_widgets/outlined_button.dart';
import 'package:asemaa_elkoon/features/service_request/presentation/widgets/elevator_list_view.dart';
import 'package:asemaa_elkoon/features/service_request/presentation/widgets/section_header.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProfileElevatorsSection extends StatefulWidget {
  final UserEntity user;
  final UserCity initialCity;

  const ProfileElevatorsSection({
    super.key,
    required this.user,
    required this.initialCity,
  });

  @override
  State<ProfileElevatorsSection> createState() =>
      _ProfileElevatorsSectionState();
}

class _ProfileElevatorsSectionState extends State<ProfileElevatorsSection> {
  late final ServiceRequestCubit _cubit;
  StreamSubscription<ServiceRequestEffect>? _sub;

  @override
  void initState() {
    super.initState();
    _cubit = di.sl<ServiceRequestCubit>()
      ..loadElevators(initialCity: widget.initialCity.apiValue);
    _sub = _cubit.effects.listen(_onEffect);
  }

  @override
  void dispose() {
    _sub?.cancel();
    _cubit.close();
    super.dispose();
  }

  void _onEffect(ServiceRequestEffect effect) {
    if (!mounted) return;
    if (effect is ServiceRequestOperationFailed &&
        effect.operation == ServiceRequestOperation.loadElevators) {
      AppSnackBar.error(context, effect.message);
    }
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return BlocProvider.value(
      value: _cubit,
      child: BlocBuilder<ServiceRequestCubit, ServiceRequestState>(
        builder: (context, state) {
          if (state.isLoading && !state.hasLoadedOnce) {
            return const Center(child: CircularProgressIndicator());
          }

          final currentCity =
              UserCity.tryFromApi(state.selectedCity) ?? widget.user.city;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SectionHeader(
                title: loc.saved_elevators,
                svgIcon: Images.location,
              ),
              SizedBox(height: SizeConfig.h(16)),
              ElevatorCityDropdown(
                value: currentCity,
                onChanged: (city) {
                  if (city != null) {
                    context.read<ServiceRequestCubit>().filterByCity(
                      city.apiValue,
                    );
                  }
                },
              ),
              SizedBox(height: SizeConfig.h(16)),
              ElevatorListView(
                elevators: state.filteredElevators,
                emptyMessage: loc.no_saved_elevators,
                itemBuilder: (context, elevator) {
                  return ElevatorCard(
                    elevator: elevator,
                    mode: ElevatorCardMode.editable,
                    allowNumberSelection: false,
                    showMaintenanceCoveredBadge: true,
                    onEdit: () => showElevatorFormBottomSheet(
                      context: context,
                      initialCity: currentCity.apiValue,
                      elevator: elevator,
                    ),
                  );
                },
              ),
              SizedBox(height: SizeConfig.h(12)),
              DashedBorderButton(
                label: loc.add_new_elevator,
                icon: Icons.add,
                onPressed: () => showElevatorFormBottomSheet(
                  context: context,
                  initialCity: currentCity.apiValue,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
