import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/features/order_details/presentation/widgets/order_details_section_card.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/widgets/work_section_header.dart';
import 'package:flutter/material.dart';

class TechnicianFormSectionCard extends StatelessWidget {
  final String title;
  final String iconPath;
  final Widget child;

  const TechnicianFormSectionCard({
    super.key,
    required this.title,
    required this.iconPath,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return OrderDetailsSectionCard(
      padding: EdgeInsets.fromLTRB(
        SizeConfig.w(18),
        SizeConfig.h(18),
        SizeConfig.w(18),
        SizeConfig.h(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          WorkSectionHeader(title: title, iconPath: iconPath),
          SizedBox(height: SizeConfig.h(18)),
          child,
        ],
      ),
    );
  }
}
