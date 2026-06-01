import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:asemaa_elkoon/features/auth/presentation/cubit/auth_state.dart';
import 'package:asemaa_elkoon/features/auth/presentation/screens/auth_otp_screen.dart';
import 'package:asemaa_elkoon/features/auth/presentation/widgets/login_footer.dart';
import 'package:asemaa_elkoon/features/auth/presentation/widgets/login_header.dart';
import 'package:asemaa_elkoon/features/auth/presentation/widgets/top_gradient_bg.dart';
import 'package:asemaa_elkoon/features/widgets/input_phone_field.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _phoneController = TextEditingController();
  String _fullPhoneNumber = '';

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    SizeConfig.init(context);
  }

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  void _handleSendOtp() {
    if (_formKey.currentState!.validate()) {
      context.read<AuthCubit>().sendOtp(_fullPhoneNumber);
    }
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is AuthError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message), backgroundColor: Colors.red),
          );
        }
        if (state is OtpSentSuccess) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => BlocProvider.value(
                value: context.read<AuthCubit>(),
                child: AuthOtpScreen(phoneNumber: state.phoneNumber),
              ),
            ),
          );
        }
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        resizeToAvoidBottomInset: false,
        body: Stack(
          children: [
            const TopGradientBackground(),
            SafeArea(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: SizeConfig.w(20)),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      Expanded(
                        child: SingleChildScrollView(
                          physics: const AlwaysScrollableScrollPhysics(),
                          child: Column(
                            children: [
                              const LoginHeader(),
                              CustomPhoneField(
                                title: loc.phone_number,
                                titleFontWeight: FontWeight.bold,
                                controller: _phoneController,
                                labelText: loc.enter_your_phone,
                                onChanged: (fullNumber) {
                                  _fullPhoneNumber = fullNumber;
                                },
                              ),
                            ],
                          ),
                        ),
                      ),
                      LoginFooter(onSubmit: _handleSendOtp),
                    ],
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
