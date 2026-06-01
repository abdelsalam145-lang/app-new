import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:flutter/material.dart';

class FormDragHandle extends StatelessWidget {
  const FormDragHandle({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: SizeConfig.w(44),
        height: SizeConfig.h(5),
        decoration: BoxDecoration(
          color: Colors.grey.shade300,
          borderRadius: BorderRadius.circular(999),
        ),
      ),
    );
  }
}
