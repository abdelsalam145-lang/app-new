import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/constants/theme/app_button_styles.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/features/profile/presentation/cubit/change_phone_cubit.dart';
import 'package:asemaa_elkoon/features/profile/presentation/cubit/change_phone_state.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SendCodeButton extends StatelessWidget {
  final VoidCallback onPressed;

  const SendCodeButton({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return BlocBuilder<ChangePhoneCubit, ChangePhoneState>(
      builder: (context, state) {
        final isLoading = state.isSendingCode;
        return SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: isLoading ? null : onPressed,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryColor,
              disabledBackgroundColor: AppColors.primaryColor.withValues(
                alpha: 0.6,
              ),
              padding: EdgeInsets.symmetric(vertical: SizeConfig.h(14)),
              shape: AppButtonStyles.roundedShape(),
            ),
            child: isLoading
                ? const SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(
                      color: Colors.white,
                      strokeWidth: 2,
                    ),
                  )
                : Text(
                    loc.send_otp,
                    style: CustomFont.cairoBold(
                      fontSize: SizeConfig.h(16),
                      color: Colors.white,
                    ),
                  ),
          ),
        );
      },
    );
  }
}
