import 'package:flutter/material.dart';

class AppSpacing {
  static double small(BuildContext context) =>
      MediaQuery.of(context).size.width * 0.02;

  static double medium(BuildContext context) =>
      MediaQuery.of(context).size.width * 0.04;
}
