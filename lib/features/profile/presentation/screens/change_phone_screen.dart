import 'dart:async';

import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/core/widgets/snack_bar/app_snack_bar.dart';
import 'package:asemaa_elkoon/features/profile/presentation/cubit/change_phone_cubit.dart';
import 'package:asemaa_elkoon/features/profile/presentation/cubit/change_phone_state.dart';
import 'package:asemaa_elkoon/features/profile/presentation/screens/change_phone_otp.dart';
import 'package:asemaa_elkoon/features/profile/presentation/widgets/send_code_button.dart';
import 'package:asemaa_elkoon/features/widgets/input_phone_field.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ChangePhoneScreen extends StatefulWidget {
  const ChangePhoneScreen({super.key});

  @override
  State<ChangePhoneScreen> createState() => _ChangePhoneScreenState();
}

class _ChangePhoneScreenState extends State<ChangePhoneScreen> {
  final _formKey = GlobalKey<FormState>();
  final _phoneController = TextEditingController();
  String _completePhone = '';
  StreamSubscription<ChangePhoneEffect>? _effectsSubscription;

  @override
  void initState() {
    super.initState();
    _effectsSubscription = context.read<ChangePhoneCubit>().effects.listen(
      _onEffect,
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    SizeConfig.init(context);
  }

  @override
  void dispose() {
    _effectsSubscription?.cancel();
    _phoneController.dispose();
    super.dispose();
  }

  void _onEffect(ChangePhoneEffect effect) {
    if (!mounted) return;

    if (effect is ChangePhoneCodeSent) {
      if (!(ModalRoute.of(context)?.isCurrent ?? false)) return;
      Navigator.of(context)
          .push<bool>(
            MaterialPageRoute(
              builder: (_) => BlocProvider.value(
                value: context.read<ChangePhoneCubit>(),
                child: ChangePhoneOtpPage(changedPhone: _completePhone),
              ),
            ),
          )
          .then((confirmed) {
            if (confirmed == true && mounted) {
              AppSnackBar.success(
                context,
                AppLocalizations.of(context)!.phone_changed_success,
              );
              Navigator.of(context).pop(_completePhone);
            }
          });
      return;
    }

    if (effect is ChangePhoneFailed) {
      if (!(ModalRoute.of(context)?.isCurrent ?? false)) return;
      AppSnackBar.error(context, effect.message);
    }
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    context.read<ChangePhoneCubit>().sendCode(_completePhone);
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: Colors.white,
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
          icon: const Icon(Icons.arrow_back_ios, color: AppColors.primaryColor),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: SizeConfig.w(20)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: SizeConfig.h(24)),
                Text(
                  loc.change_phone_subtitle,
                  style: CustomFont.cairoRegular(
                    fontSize: SizeConfig.h(14),
                    color: AppColors.mutedTextColor,
                  ),
                ),
                SizedBox(height: SizeConfig.h(24)),
                CustomPhoneField(
                  controller: _phoneController,
                  labelText: loc.enter_your_phone,
                  title: loc.phone_number,
                  onChanged: (phone) => _completePhone = phone,
                ),
                SizedBox(height: SizeConfig.h(32)),
                SendCodeButton(onPressed: _submit),
                SizedBox(height: SizeConfig.h(24)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
