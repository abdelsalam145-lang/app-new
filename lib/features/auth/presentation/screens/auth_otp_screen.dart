import 'package:asemaa_elkoon/core/di/injection_container.dart' as di;
import 'package:asemaa_elkoon/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:asemaa_elkoon/features/auth/presentation/cubit/auth_state.dart';
import 'package:asemaa_elkoon/features/auth/presentation/screens/otp_screen.dart';
import 'package:asemaa_elkoon/features/shared/config/app_config.dart';
import 'package:asemaa_elkoon/features/shared/config/app_role.dart';
import 'package:asemaa_elkoon/features/shared/navigation/app_shell_resolver.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AuthOtpScreen extends StatefulWidget {
  final String phoneNumber;

  const AuthOtpScreen({super.key, required this.phoneNumber});

  @override
  State<AuthOtpScreen> createState() => _AuthOtpScreenState();
}

class _AuthOtpScreenState extends State<AuthOtpScreen> {
  late String _currentPhone;
  int _errorCount = 0;

  @override
  void initState() {
    super.initState();
    _currentPhone = widget.phoneNumber;
  }

  void _navigateToShell(BuildContext context, AppRole role) {
    final config = di.sl<AppConfig>();
    final shell = AppShellResolver(
      config,
    ).resolveAuthenticatedShell(role: role);
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => shell),
      (_) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is AuthError) {
          setState(() => _errorCount++);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message), backgroundColor: Colors.red),
          );
        }
        if (state is OtpSentSuccess) {
          setState(() => _currentPhone = state.phoneNumber);
        }
        if (state is OtpVerified) {
          _navigateToShell(context, state.session.role);
        }
      },
      builder: (context, state) {
        return OtpScreen(
          phoneNumber: _currentPhone,
          isLoading: state is AuthLoading,
          isSendingCode: false,
          errorCount: _errorCount,
          onOtpCompleted: (otp) => context.read<AuthCubit>().verifyOtp(
            phoneNumber: _currentPhone,
            otpCode: otp,
          ),
          onResend: () => context.read<AuthCubit>().sendOtp(_currentPhone),
          onEditPhone: (newPhone) =>
              context.read<AuthCubit>().sendOtp(newPhone),
        );
      },
    );
  }
}
