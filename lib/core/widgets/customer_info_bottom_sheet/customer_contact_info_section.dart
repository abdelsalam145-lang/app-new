import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/core/widgets/customer_info_bottom_sheet/customer_info_text_utils.dart';
import 'package:asemaa_elkoon/core/widgets/customer_info_bottom_sheet/customer_info_tile.dart';
import 'package:flutter/material.dart';

class CustomerContactInfoSection extends StatelessWidget {
  final String? phone;
  final String? secondaryPhone;
  final String? city;
  final String? address;
  final String primaryPhoneLabel;
  final String secondaryPhoneLabel;
  final String cityLabel;
  final String addressLabel;

  const CustomerContactInfoSection({
    super.key,
    this.phone,
    this.secondaryPhone,
    this.city,
    this.address,
    required this.primaryPhoneLabel,
    required this.secondaryPhoneLabel,
    required this.cityLabel,
    required this.addressLabel,
  });

  @override
  Widget build(BuildContext context) {
    final children = <Widget>[];

    void addTile(Widget tile) {
      if (children.isNotEmpty) {
        children.add(SizedBox(height: SizeConfig.h(10)));
      }
      children.add(tile);
    }

    if (CustomerInfoTextUtils.hasText(phone)) {
      addTile(CustomerPhoneTile(label: primaryPhoneLabel, value: phone!));
    }

    if (CustomerInfoTextUtils.hasText(secondaryPhone)) {
      addTile(
        CustomerPhoneTile(label: secondaryPhoneLabel, value: secondaryPhone!),
      );
    }

    if (CustomerInfoTextUtils.hasText(city)) {
      addTile(
        CustomerInfoTextTile(
          icon: Icons.location_city_rounded,
          label: cityLabel,
          value: city!,
        ),
      );
    }

    if (CustomerInfoTextUtils.hasText(address)) {
      addTile(
        CustomerInfoTextTile(
          icon: Icons.location_on_rounded,
          label: addressLabel,
          value: address!,
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: children,
    );
  }
}
