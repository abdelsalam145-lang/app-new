import 'package:asemaa_elkoon/core/constants/theme/app_button_styles.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/features/widgets/input_phone_field.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';

/// Shows a bottom sheet where the user can enter a new phone number.
/// Calls [onConfirm] with the raw local number on confirmation.
Future<void> showEditPhoneBottomSheet({
  required BuildContext context,
  required ValueChanged<String> onConfirm,
}) {
  return showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => _EditPhoneSheet(onConfirm: onConfirm),
  );
}

class _EditPhoneSheet extends StatefulWidget {
  final ValueChanged<String> onConfirm;

  const _EditPhoneSheet({required this.onConfirm});

  @override
  State<_EditPhoneSheet> createState() => _EditPhoneSheetState();
}

class _EditPhoneSheetState extends State<_EditPhoneSheet> {
  final _controller = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  String _phoneNumber = '';

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    if (_phoneNumber.isEmpty) return;
    Navigator.of(context).pop();
    widget.onConfirm(_phoneNumber);
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return Container(
      padding: EdgeInsets.fromLTRB(
        SizeConfig.w(20),
        SizeConfig.h(24),
        SizeConfig.w(20),
        SizeConfig.h(24) + bottomInset,
      ),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: SizeConfig.w(40),
                height: SizeConfig.h(4),
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            SizedBox(height: SizeConfig.h(20)),
            Text(
              loc.change_phone,
              style: CustomFont.cairoBold(
                fontSize: SizeConfig.h(18),
                color: AppColors.primaryColor,
              ),
            ),
            SizedBox(height: SizeConfig.h(16)),
            CustomPhoneField(
              controller: _controller,
              labelText: loc.enter_your_phone,
              onChanged: (number) => _phoneNumber = number,
            ),
            SizedBox(height: SizeConfig.h(20)),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _submit,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryColor,
                  padding: EdgeInsets.symmetric(vertical: SizeConfig.h(14)),
                  shape: AppButtonStyles.roundedShape(),
                ),
                child: Text(
                  loc.confirm,
                  style: CustomFont.cairoBold(
                    fontSize: SizeConfig.h(16),
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
