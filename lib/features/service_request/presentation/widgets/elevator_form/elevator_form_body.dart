import 'package:asemaa_elkoon/core/helper/map_coordinate_utils.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/features/service_request/presentation/widgets/elevator_card_widgets/save_elevator_button.dart';
import 'package:asemaa_elkoon/features/service_request/presentation/widgets/elevator_city_dropdown.dart';
import 'package:asemaa_elkoon/features/service_request/presentation/widgets/elevator_form/elevator_form_controller.dart';
import 'package:asemaa_elkoon/features/service_request/presentation/widgets/elevator_form_widgets/elevator_number_fields.dart';
import 'package:asemaa_elkoon/features/service_request/presentation/widgets/elevator_form_widgets/form_drag_handle.dart';
import 'package:asemaa_elkoon/features/service_request/presentation/widgets/elevator_form_widgets/form_header.dart';
import 'package:asemaa_elkoon/features/service_request/presentation/widgets/elevator_form_widgets/form_location_section.dart';
import 'package:asemaa_elkoon/features/service_request/presentation/widgets/elevator_form_widgets/form_text_field.dart';
import 'package:asemaa_elkoon/features/widgets/input_phone_field.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class ElevatorFormBody extends StatelessWidget {
  final ElevatorFormController controller;
  final ScrollController scrollController;
  final bool isEditing;
  final VoidCallback onSave;

  const ElevatorFormBody({
    super.key,
    required this.controller,
    required this.scrollController,
    required this.isEditing,
    required this.onSave,
  });

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final initialLocation =
            MapCoordinateUtils.hasUsableCoordinates(
              controller.lat,
              controller.lng,
            )
            ? LatLng(controller.lat, controller.lng)
            : null;

        return SingleChildScrollView(
          controller: scrollController,
          padding: EdgeInsets.symmetric(
            horizontal: SizeConfig.w(20),
            vertical: SizeConfig.h(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const FormDragHandle(),
              SizedBox(height: SizeConfig.h(16)),
              FormHeader(isEditing: isEditing),
              SizedBox(height: SizeConfig.h(20)),
              ElevatorCityDropdown(
                value: controller.selectedCity,
                onChanged: controller.updateCity,
              ),
              SizedBox(height: SizeConfig.h(16)),
              FormLocationSection(
                initialLocation: initialLocation,
                initialAddress: controller.address.isEmpty
                    ? null
                    : controller.address,
                onLocationPicked: controller.updateLocation,
              ),
              SizedBox(height: SizeConfig.h(16)),
              FormTextField(
                title: loc.elevator_type,
                hint: loc.enter_elevator_type,
                controller: controller.elevatorTypeController,
                icon: Icons.elevator_outlined,
              ),
              SizedBox(height: SizeConfig.h(16)),
              ElevatorNumberFields(controller: controller, loc: loc),
              SizedBox(height: SizeConfig.h(16)),
              FormTextField(
                title: loc.elevator_name,
                hint: loc.enter_elevator_name,
                controller: controller.nameController,
                icon: Icons.badge_outlined,
                validator: (value) => (value == null || value.trim().isEmpty)
                    ? loc.validation_elevator_name_required
                    : null,
              ),
              SizedBox(height: SizeConfig.h(16)),
              FormTextField(
                title: loc.district,
                hint: loc.enter_district,
                controller: controller.districtController,
                icon: Icons.map_outlined,
              ),
              SizedBox(height: SizeConfig.h(16)),
              FormTextField(
                title: loc.responsible_person,
                hint: loc.responsible_person_hint,
                controller: controller.responsiblePersonController,
                icon: Icons.person_outline,
              ),
              SizedBox(height: SizeConfig.h(16)),
              CustomPhoneField(
                title: loc.responsible_phone,
                labelText: loc.responsible_phone_hint,
                controller: controller.responsiblePhoneController,
                isRequired: false,
                onChanged: controller.updatePhone,
              ),
              SizedBox(height: SizeConfig.h(24)),
              ElevatorSaveButton(isEditing: isEditing, onPressed: onSave),
              SizedBox(height: SizeConfig.h(24)),
            ],
          ),
        );
      },
    );
  }
}
