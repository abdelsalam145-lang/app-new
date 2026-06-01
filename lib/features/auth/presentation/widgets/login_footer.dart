import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/di/injection_container.dart' as di;
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:asemaa_elkoon/features/auth/presentation/cubit/auth_state.dart';
import 'package:asemaa_elkoon/features/auth/presentation/screens/register_screen.dart';
import 'package:asemaa_elkoon/features/auth/presentation/widgets/auth_legal_links.dart';
import 'package:asemaa_elkoon/features/shared/config/app_config.dart';
import 'package:asemaa_elkoon/features/shared/config/auth_flow_type.dart';
import 'package:asemaa_elkoon/features/widgets/custom_elvated_button.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginFooter extends StatelessWidget {
  final VoidCallback onSubmit;

  const LoginFooter({super.key, required this.onSubmit});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final config = di.sl<AppConfig>();
    final showRegister = config.authFlowType == AuthFlowType.registerAndLogin;

    return Column(
      children: [
        BlocBuilder<AuthCubit, AuthState>(
          builder: (context, state) {
            return CustomButton(
              text: loc.send_otp,
              onPressed: onSubmit,
              isLoading: state is AuthLoading,
            );
          },
        ),
        SizedBox(height: SizeConfig.h(16)),
        AuthLegalLinks(leadText: loc.terms_login, termsLabel: loc.terms_of_use),
        if (showRegister) ...[
          SizedBox(height: SizeConfig.h(8)),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                loc.dont_have_account,
                style: CustomFont.cairoRegular(
                  fontSize: SizeConfig.h(14),
                  color: Colors.black,
                ),
              ),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => BlocProvider.value(
                        value: context.read<AuthCubit>(),
                        child: const RegisterScreen(),
                      ),
                    ),
                  );
                },
                child: Text(
                  loc.sign_up,
                  style: CustomFont.cairoBold(
                    fontSize: SizeConfig.h(14),
                    color: AppColors.primaryColor,
                  ).copyWith(decoration: TextDecoration.underline),
                ),
              ),
            ],
          ),
        ],
        SizedBox(height: SizeConfig.h(16)),
      ],
    );
  }
}
