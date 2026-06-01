import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:flutter/material.dart';

class TechnicianMultilineTextField extends StatefulWidget {
  final String value;
  final String hintText;
  final ValueChanged<String> onChanged;

  const TechnicianMultilineTextField({
    super.key,
    required this.value,
    required this.hintText,
    required this.onChanged,
  });

  @override
  State<TechnicianMultilineTextField> createState() =>
      _TechnicianMultilineTextFieldState();
}

class _TechnicianMultilineTextFieldState
    extends State<TechnicianMultilineTextField> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.value);
  }

  @override
  void didUpdateWidget(TechnicianMultilineTextField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.value == widget.value) return;
    if (_controller.text == widget.value) return;
    _controller.text = widget.value;
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: _controller,
      maxLines: 4,
      style: CustomFont.cairoRegular(fontSize: SizeConfig.h(14)),
      onChanged: (value) => widget.onChanged(value.trim()),
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.white,
        hintText: widget.hintText,
        hintStyle: CustomFont.cairoRegular(
          fontSize: SizeConfig.h(13),
          color: AppColors.mutedTextColor,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(SizeConfig.w(12)),
          borderSide: const BorderSide(color: AppColors.cardBorderColor),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(SizeConfig.w(12)),
          borderSide: const BorderSide(color: AppColors.cardBorderColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(SizeConfig.w(12)),
          borderSide: const BorderSide(
            color: AppColors.primaryColor,
            width: 1.2,
          ),
        ),
        contentPadding: EdgeInsets.symmetric(
          horizontal: SizeConfig.w(14),
          vertical: SizeConfig.h(12),
        ),
      ),
    );
  }
}
