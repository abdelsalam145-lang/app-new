import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/features/widgets/custom_elvated_button.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';

class RejectReasonSheet extends StatefulWidget {
  final void Function(String reason) onConfirm;

  const RejectReasonSheet({super.key, required this.onConfirm});

  @override
  State<RejectReasonSheet> createState() => _RejectReasonSheetState();
}

class _RejectReasonSheetState extends State<RejectReasonSheet> {
  final _controller = TextEditingController();
  bool _hasText = false;

  @override
  void initState() {
    super.initState();
    _controller.addListener(() {
      final filled = _controller.text.trim().isNotEmpty;
      if (filled != _hasText) setState(() => _hasText = filled);
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _confirm() {
    final reason = _controller.text.trim();
    if (reason.isEmpty) return;
    debugPrint('[RejectSheet] _confirm — reason="$reason"');
    widget.onConfirm(reason);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return Padding(
      padding: EdgeInsets.only(
        left: SizeConfig.w(20),
        right: SizeConfig.w(20),
        top: SizeConfig.h(20),
        bottom: MediaQuery.of(context).viewInsets.bottom + SizeConfig.h(24),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Center(
            child: Container(
              width: SizeConfig.w(40),
              height: SizeConfig.h(4),
              decoration: BoxDecoration(
                color: AppColors.dividerColor,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          SizedBox(height: SizeConfig.h(16)),
          Text(
            loc.technician_reject_reason_title,
            textAlign: TextAlign.center,
            style: CustomFont.cairoBold(
              fontSize: SizeConfig.h(16),
              color: AppColors.onSurfaceColor,
            ),
          ),
          SizedBox(height: SizeConfig.h(20)),
          TextField(
            controller: _controller,
            maxLines: 4,
            autofocus: true,
            style: CustomFont.cairoRegular(fontSize: SizeConfig.h(14)),
            decoration: InputDecoration(
              hintText: loc.technician_reject_reason_hint,
              hintStyle: CustomFont.cairoRegular(
                fontSize: SizeConfig.h(13),
                color: AppColors.mutedTextColor,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(SizeConfig.w(10)),
                borderSide: const BorderSide(color: AppColors.cardBorderColor),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(SizeConfig.w(10)),
                borderSide: const BorderSide(color: AppColors.cardBorderColor),
              ),
              contentPadding: EdgeInsets.symmetric(
                horizontal: SizeConfig.w(14),
                vertical: SizeConfig.h(12),
              ),
            ),
          ),
          SizedBox(height: SizeConfig.h(16)),
          Opacity(
            opacity: _hasText ? 1.0 : 0.4,
            child: CustomButton(text: loc.confirm, onPressed: _confirm),
          ),
        ],
      ),
    );
  }
}
