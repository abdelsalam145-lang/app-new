import 'dart:async';

import 'package:asemaa_elkoon/core/constants/custom_images.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/features/auth/presentation/widgets/edit_phone_bottom_sheet.dart';
import 'package:asemaa_elkoon/features/auth/presentation/widgets/otp_input_row.dart';
import 'package:asemaa_elkoon/features/auth/presentation/widgets/otp_phone_row.dart';
import 'package:asemaa_elkoon/features/auth/presentation/widgets/top_gradient_bg.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';

/// A reusable OTP verification screen with no cubit dependency.
///
/// Pass [appBar] to show a standard AppBar (e.g. change-phone flow).
/// Omit it to get the auth-style gradient + logo header.
///
/// Increment [errorCount] whenever the parent receives a verification error —
/// the screen will clear the OTP boxes in response.
///
/// Pass [onEditPhone] to show an inline edit-phone button (auth flow only).
class OtpScreen extends StatefulWidget {
  final String phoneNumber;
  final PreferredSizeWidget? appBar;
  final String? subtitle;
  final bool isLoading;
  final bool isSendingCode;
  final int errorCount;
  final void Function(String otp) onOtpCompleted;
  final void Function() onResend;
  final void Function(String newPhone)? onEditPhone;

  const OtpScreen({
    super.key,
    required this.phoneNumber,
    required this.onOtpCompleted,
    required this.onResend,
    this.appBar,
    this.subtitle,
    this.isLoading = false,
    this.isSendingCode = false,
    this.errorCount = 0,
    this.onEditPhone,
  });

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  static const int _timerDuration = 60;

  final List<TextEditingController> _controllers = List.generate(
    6,
    (_) => TextEditingController(),
  );
  final List<FocusNode> _focusNodes = List.generate(6, (_) => FocusNode());

  late int _secondsRemaining;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    SizeConfig.init(context);
  }

  @override
  void didUpdateWidget(OtpScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Clear boxes when the parent signals an error.
    if (widget.errorCount != oldWidget.errorCount) {
      _clearOtpBoxes();
    }
    // Phone changed (edit-phone in auth) → clear boxes and reset timer for new OTP.
    if (widget.phoneNumber != oldWidget.phoneNumber) {
      _clearOtpBoxes();
      _startTimer();
    }
  }

  void _startTimer() {
    _secondsRemaining = _timerDuration;
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (_secondsRemaining == 0) {
        t.cancel();
      } else {
        setState(() => _secondsRemaining--);
      }
    });
  }

  void _clearOtpBoxes() {
    for (final c in _controllers) {
      c.clear();
    }
    if (_focusNodes.isNotEmpty) _focusNodes.first.requestFocus();
  }

  void _resendOtp() {
    if (_secondsRemaining > 0 || widget.isSendingCode) return;
    _clearOtpBoxes();
    widget.onResend();
    _startTimer();
  }

  void _onEditPhoneTapped() {
    showEditPhoneBottomSheet(context: context, onConfirm: widget.onEditPhone!);
  }

  String get _formattedTimer {
    final minutes = (_secondsRemaining ~/ 60).toString().padLeft(2, '0');
    final seconds = (_secondsRemaining % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  @override
  void dispose() {
    _timer?.cancel();
    for (final c in _controllers) {
      c.dispose();
    }
    for (final f in _focusNodes) {
      f.dispose();
    }
    super.dispose();
  }

  Widget _buildBody(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final hasAppBar = widget.appBar != null;
    final canResend = _secondsRemaining == 0 && !widget.isSendingCode;

    final content = SafeArea(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: SizeConfig.w(20)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: SizeConfig.h(hasAppBar ? 32 : 20)),
            if (!hasAppBar) ...[
              RepaintBoundary(
                child: Image.asset(Images.logo, height: SizeConfig.h(100)),
              ),
              SizedBox(height: SizeConfig.h(32)),
            ],
            Text(
              loc.enter_otp,
              style: CustomFont.cairoBold(
                fontSize: SizeConfig.h(22),
                color: AppColors.primaryColor,
              ),
            ),
            SizedBox(height: SizeConfig.h(12)),
            Text(
              widget.subtitle ?? loc.otp_sent_to,
              textAlign: TextAlign.center,
              style: CustomFont.cairoRegular(
                fontSize: SizeConfig.h(14),
                color: Colors.grey,
              ),
            ),
            if (widget.onEditPhone != null) ...[
              SizedBox(height: SizeConfig.h(8)),
              OtpPhoneRow(
                phoneNumber: widget.phoneNumber,
                onEditTapped: _onEditPhoneTapped,
              ),
            ],
            SizedBox(height: SizeConfig.h(32)),
            OtpInputRow(
              controllers: _controllers,
              focusNodes: _focusNodes,
              onCompleted: widget.onOtpCompleted,
            ),
            SizedBox(height: SizeConfig.h(24)),
            if (widget.isLoading)
              const CircularProgressIndicator(color: AppColors.primaryColor)
            else
              Text(
                _formattedTimer,
                style: CustomFont.cairoBold(
                  fontSize: SizeConfig.h(18),
                  color: AppColors.primaryColor,
                ),
              ),
            SizedBox(height: SizeConfig.h(16)),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  loc.didnt_receive_code,
                  style: CustomFont.cairoRegular(
                    fontSize: SizeConfig.h(14),
                    color: Colors.black,
                  ),
                ),
                TextButton(
                  onPressed: canResend ? _resendOtp : null,
                  child: Text(
                    loc.request_new_code,
                    style:
                        CustomFont.cairoBold(
                          fontSize: SizeConfig.h(14),
                          color: canResend
                              ? AppColors.primaryColor
                              : Colors.grey,
                        ).copyWith(
                          decoration: canResend
                              ? TextDecoration.underline
                              : TextDecoration.none,
                        ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );

    if (hasAppBar) return content;

    return Stack(children: [const TopGradientBackground(), content]);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: widget.appBar,
      body: _buildBody(context),
    );
  }
}
