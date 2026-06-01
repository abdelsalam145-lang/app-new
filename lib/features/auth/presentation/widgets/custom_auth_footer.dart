import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/features/auth/presentation/widgets/auth_legal_links.dart';
import 'package:asemaa_elkoon/features/auth/presentation/screens/login_screen.dart';
import 'package:asemaa_elkoon/features/widgets/custom_elvated_button.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';

class RegisterFooter extends StatelessWidget {
  final VoidCallback onSubmit;

  const RegisterFooter({super.key, required this.onSubmit});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return Column(
      children: [
        CustomButton(text: loc.create_account, onPressed: onSubmit),
        SizedBox(height: SizeConfig.h(12)),
        AuthLegalLinks(
          leadText: loc.clicking_accept_terms,
          termsLabel: loc.terms_and_conditions,
        ),
        SizedBox(height: SizeConfig.h(8)),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              loc.have_account,
              style: CustomFont.cairoRegular(
                fontSize: SizeConfig.h(14),
                color: Colors.black,
              ),
            ),
            TextButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const LoginScreen()),
                );
              },
              child: Text(
                loc.login_now,
                style: CustomFont.cairoBold(
                  fontSize: SizeConfig.h(14),
                  color: AppColors.primaryColor,
                ).copyWith(decoration: TextDecoration.underline),
              ),
            ),
          ],
        ),
        SizedBox(height: SizeConfig.h(16)),
      ],
    );
  }
}
