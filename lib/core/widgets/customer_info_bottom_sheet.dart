import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/core/widgets/customer_info_bottom_sheet/customer_contact_info_section.dart';
import 'package:asemaa_elkoon/core/widgets/customer_info_bottom_sheet/customer_elevator_details_section.dart';
import 'package:asemaa_elkoon/core/widgets/customer_info_bottom_sheet/customer_info_bottom_sheet_header.dart';
import 'package:asemaa_elkoon/core/widgets/customer_info_bottom_sheet/customer_info_section_label.dart';
import 'package:asemaa_elkoon/core/widgets/customer_info_bottom_sheet/customer_info_text_utils.dart';
import 'package:asemaa_elkoon/core/widgets/customer_info_bottom_sheet_models.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';

class CustomerInfoBottomSheet extends StatelessWidget {
  final String name;
  final String? phone;
  final String? secondaryPhone;
  final String? city;
  final String? address;
  final CustomerElevatorDetails? elevatorDetails;

  const CustomerInfoBottomSheet({
    super.key,
    required this.name,
    this.phone,
    this.secondaryPhone,
    this.city,
    this.address,
    this.elevatorDetails,
  });

  static Future<void> show(
    BuildContext context, {
    required String name,
    String? phone,
    String? secondaryPhone,
    String? city,
    String? address,
    CustomerElevatorDetails? elevatorDetails,
  }) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => CustomerInfoBottomSheet(
        name: name,
        phone: phone,
        secondaryPhone: secondaryPhone,
        city: city,
        address: address,
        elevatorDetails: elevatorDetails,
      ),
    );
  }

  bool get _hasContactInfo =>
      CustomerInfoTextUtils.hasText(phone) ||
      CustomerInfoTextUtils.hasText(secondaryPhone) ||
      CustomerInfoTextUtils.hasText(city) ||
      CustomerInfoTextUtils.hasText(address);

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final bottomPadding = MediaQuery.of(context).viewPadding.bottom;
    final maxHeight = MediaQuery.of(context).size.height * 0.88;
    final hasElevatorDetails = elevatorDetails?.hasContent ?? false;

    return Container(
      constraints: BoxConstraints(maxHeight: maxHeight),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(SizeConfig.w(28)),
        ),
      ),
      child: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(
            SizeConfig.w(24),
            SizeConfig.h(12),
            SizeConfig.w(24),
            SizeConfig.h(20) + bottomPadding,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const CustomerInfoBottomSheetDragHandle(),
              SizedBox(height: SizeConfig.h(24)),
              CustomerInfoBottomSheetHeader(
                name: name,
                badgeLabel: loc.client_info,
              ),
              if (_hasContactInfo) ...[
                SizedBox(height: SizeConfig.h(24)),
                CustomerInfoSectionLabel(label: loc.contact_info),
                SizedBox(height: SizeConfig.h(14)),
                CustomerContactInfoSection(
                  phone: phone,
                  secondaryPhone: secondaryPhone,
                  city: city,
                  address: address,
                  primaryPhoneLabel: loc.client_primary_phone,
                  secondaryPhoneLabel: loc.client_secondary_phone,
                  cityLabel: loc.city,
                  addressLabel: loc.address,
                ),
              ],
              if (hasElevatorDetails) ...[
                SizedBox(height: SizeConfig.h(24)),
                CustomerInfoSectionLabel(label: loc.elevator_section),
                SizedBox(height: SizeConfig.h(14)),
                CustomerElevatorDetailsSection(
                  details: elevatorDetails!,
                  elevatorNumberLabel: loc.elevator_number,
                  elevatorNameLabel: loc.elevator_name,
                  elevatorTypeLabel: loc.elevator_type,
                  cityLabel: loc.city,
                  districtLabel: loc.district,
                  responsiblePersonLabel: loc.responsible_person,
                  responsiblePhoneLabel: loc.responsible_phone,
                  locationLabel: loc.selected_location_label,
                  openInMapsLabel: loc.open_in_google_maps,
                  paymentPlanLabel: loc.elevator_payment_plan,
                  subscriptionStartLabel: loc.elevator_subscription_start,
                  subscriptionEndLabel: loc.elevator_subscription_end,
                  subscribedLabel: loc.subscribed,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
