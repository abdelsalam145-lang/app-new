import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class OtpInputRow extends StatelessWidget {
  final List<TextEditingController> controllers;
  final List<FocusNode> focusNodes;
  final ValueChanged<String> onCompleted;

  const OtpInputRow({
    super.key,
    required this.controllers,
    required this.focusNodes,
    required this.onCompleted,
  }) : assert(controllers.length == 6 && focusNodes.length == 6);

  String get _currentOtp => controllers.map((c) => c.text).join();

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: List.generate(
          6,
          (i) => _OtpBox(
            controller: controllers[i],
            focusNode: focusNodes[i],
            onChanged: (value) {
              if (value.length == 1) {
                // Advance to next box
                if (i < 5) {
                  focusNodes[i + 1].requestFocus();
                } else {
                  focusNodes[i].unfocus();
                }
              } else if (value.isEmpty && i > 0) {
                // Move back on delete
                focusNodes[i - 1].requestFocus();
              }
              final otp = _currentOtp;
              if (otp.length == 6) onCompleted(otp);
            },
          ),
        ),
      ),
    );
  }
}

class _OtpBox extends StatelessWidget {
  final TextEditingController controller;
  final FocusNode focusNode;
  final ValueChanged<String> onChanged;

  const _OtpBox({
    required this.controller,
    required this.focusNode,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final boxSize = SizeConfig.w(48);

    return SizedBox(
      width: boxSize,
      height: boxSize,
      child: TextFormField(
        controller: controller,
        focusNode: focusNode,
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        maxLength: 1,
        style: CustomFont.cairoBold(
          fontSize: SizeConfig.h(20),
          color: Colors.black,
        ),
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        decoration: InputDecoration(
          counterText: '',
          contentPadding: EdgeInsets.zero,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(SizeConfig.w(12)),
            borderSide: const BorderSide(
              color: AppColors.primaryColor,
              width: 1.5,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(SizeConfig.w(12)),
            borderSide: const BorderSide(
              color: AppColors.primaryColor,
              width: 2,
            ),
          ),
          filled: true,
          fillColor: Colors.white,
        ),
        onChanged: onChanged,
      ),
    );
  }
}
