import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:flutter/material.dart';

class TechnicianWorkFormScroll extends StatelessWidget {
  final Widget child;

  const TechnicianWorkFormScroll({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
        SizeConfig.w(20),
        SizeConfig.h(4),
        SizeConfig.w(20),
        SizeConfig.h(24),
      ),
      child: child,
    );
  }
}
