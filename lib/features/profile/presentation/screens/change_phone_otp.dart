import 'dart:async';

import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/phone_formatter.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/core/widgets/snack_bar/app_snack_bar.dart';
import 'package:asemaa_elkoon/features/auth/presentation/screens/otp_screen.dart';
import 'package:asemaa_elkoon/features/profile/presentation/cubit/change_phone_cubit.dart';
import 'package:asemaa_elkoon/features/profile/presentation/cubit/change_phone_state.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ChangePhoneOtpPage extends StatefulWidget {
  final String changedPhone;

  const ChangePhoneOtpPage({super.key, required this.changedPhone});

  @override
  State<ChangePhoneOtpPage> createState() => ChangePhoneOtpPageState();
}

class ChangePhoneOtpPageState extends State<ChangePhoneOtpPage> {
  int _errorCount = 0;
  StreamSubscription<ChangePhoneEffect>? _sub;

  @override
  void initState() {
    super.initState();
    _sub = context.read<ChangePhoneCubit>().effects.listen(_onEffect);
  }

  @override
  void dispose() {
    _sub?.cancel();
    super.dispose();
  }

  void _onEffect(ChangePhoneEffect effect) {
    if (!mounted) return;
    if (effect is ChangePhoneConfirmed) {
      Navigator.of(context).pop(true);
      return;
    }
    if (effect is ChangePhoneFailed) {
      setState(() => _errorCount++);
      AppSnackBar.error(context, effect.message);
    }
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return BlocBuilder<ChangePhoneCubit, ChangePhoneState>(
      builder: (context, state) {
        return OtpScreen(
          phoneNumber: widget.changedPhone,
          appBar: AppBar(
            backgroundColor: Colors.white,
            elevation: 0,
            centerTitle: true,
            title: Text(
              loc.change_phone,
              style: CustomFont.cairoBold(
                fontSize: SizeConfig.h(18),
                color: AppColors.primaryColor,
              ),
            ),
            leading: IconButton(
              icon: const Icon(
                Icons.arrow_back_ios,
                color: AppColors.primaryColor,
              ),
              onPressed: () => Navigator.of(context).pop(false),
            ),
          ),
          subtitle: loc.code_sent_to_phone(
            PhoneFormatter.display(widget.changedPhone),
          ),
          isLoading: state.isConfirming,
          isSendingCode: state.isSendingCode,
          errorCount: _errorCount,
          onOtpCompleted: (otp) => context.read<ChangePhoneCubit>().confirmCode(
            widget.changedPhone,
            otp,
          ),
          onResend: () =>
              context.read<ChangePhoneCubit>().sendCode(widget.changedPhone),
        );
      },
    );
  }
}
