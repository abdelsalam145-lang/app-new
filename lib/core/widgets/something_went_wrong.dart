import 'dart:math' as math;
import 'package:asemaa_elkoon/core/constants/theme/app_button_styles.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';

class SomethingWentWrong extends StatefulWidget {
  final String? message;
  final VoidCallback? onRetry;

  const SomethingWentWrong({super.key, this.message, this.onRetry});

  @override
  State<SomethingWentWrong> createState() => _SomethingWentWrongState();
}

class _SomethingWentWrongState extends State<SomethingWentWrong>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scaleAnim;
  late final Animation<double> _fadeAnim;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    _scaleAnim = CurvedAnimation(parent: _controller, curve: Curves.elasticOut);
    _fadeAnim = CurvedAnimation(parent: _controller, curve: Curves.easeIn);
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fadeAnim,
      child: Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: SizeConfig.w(32)),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ScaleTransition(
                scale: _scaleAnim,
                child: const _ErrorIllustration(),
              ),
              SizedBox(height: SizeConfig.h(32)),
              Text(
                AppLocalizations.of(context)!.error_title,
                style: CustomFont.cairoBold(
                  fontSize: SizeConfig.h(22),
                  color: const Color(0xFF1A1A2E),
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: SizeConfig.h(10)),
              Text(
                AppLocalizations.of(context)!.error_subtitle,
                style: CustomFont.cairoRegular(
                  fontSize: SizeConfig.h(14),
                  color: const Color(0xFF8A8FA8),
                ),
                textAlign: TextAlign.center,
              ),
              if (widget.message != null) ...[
                SizedBox(height: SizeConfig.h(12)),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: SizeConfig.w(16),
                    vertical: SizeConfig.h(10),
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF5F7FF),
                    borderRadius: BorderRadius.circular(SizeConfig.w(12)),
                    border: Border.all(
                      color: AppColors.primaryColor.withValues(alpha: 0.15),
                    ),
                  ),
                  child: Text(
                    widget.message!,
                    style: CustomFont.cairoRegular(
                      fontSize: SizeConfig.h(12),
                      color: const Color(0xFF8A8FA8),
                    ),
                    textAlign: TextAlign.center,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
              SizedBox(height: SizeConfig.h(36)),
              if (widget.onRetry != null)
                _RetryButton(onRetry: widget.onRetry!),
            ],
          ),
        ),
      ),
    );
  }
}

class _ErrorIllustration extends StatelessWidget {
  const _ErrorIllustration();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: SizeConfig.w(180),
      height: SizeConfig.w(180),
      child: CustomPaint(painter: _IllustrationPainter()),
    );
  }
}

class _IllustrationPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;
    final r = size.width / 2;

    // Outer soft glow ring
    final glowPaint = Paint()
      ..color = AppColors.primaryColor.withValues(alpha: 0.07)
      ..style = PaintingStyle.fill;
    canvas.drawCircle(Offset(cx, cy), r, glowPaint);

    // Middle ring
    final midPaint = Paint()
      ..color = AppColors.primaryColor.withValues(alpha: 0.12)
      ..style = PaintingStyle.fill;
    canvas.drawCircle(Offset(cx, cy), r * 0.78, midPaint);

    // Inner circle
    final innerPaint = Paint()
      ..color = AppColors.primaryColor.withValues(alpha: 0.9)
      ..style = PaintingStyle.fill;
    canvas.drawCircle(Offset(cx, cy), r * 0.58, innerPaint);

    // White circle face
    final facePaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;
    canvas.drawCircle(Offset(cx, cy), r * 0.52, facePaint);

    // Draw exclamation mark — stem
    final markPaint = Paint()
      ..color = AppColors.primaryColor
      ..strokeCap = StrokeCap.round
      ..strokeWidth = r * 0.1
      ..style = PaintingStyle.stroke;

    canvas.drawLine(
      Offset(cx, cy - r * 0.26),
      Offset(cx, cy + r * 0.08),
      markPaint,
    );

    // Draw exclamation dot
    final dotPaint = Paint()
      ..color = AppColors.primaryColor
      ..style = PaintingStyle.fill;
    canvas.drawCircle(Offset(cx, cy + r * 0.22), r * 0.065, dotPaint);

    // Small decorative dots around
    _drawOrbitDot(canvas, cx, cy, r * 0.95, math.pi * 0.25, r * 0.04);
    _drawOrbitDot(canvas, cx, cy, r * 0.95, math.pi * 1.10, r * 0.03);
    _drawOrbitDot(canvas, cx, cy, r * 0.90, math.pi * 1.75, r * 0.05);
  }

  void _drawOrbitDot(
    Canvas canvas,
    double cx,
    double cy,
    double orbit,
    double angle,
    double dotR,
  ) {
    final dx = cx + orbit * math.cos(angle);
    final dy = cy + orbit * math.sin(angle);
    canvas.drawCircle(
      Offset(dx, dy),
      dotR,
      Paint()..color = AppColors.primaryColor.withValues(alpha: 0.35),
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _RetryButton extends StatefulWidget {
  final VoidCallback onRetry;
  const _RetryButton({required this.onRetry});

  @override
  State<_RetryButton> createState() => _RetryButtonState();
}

class _RetryButtonState extends State<_RetryButton> {
  bool _loading = false;

  Future<void> _handleRetry() async {
    setState(() => _loading = true);
    await Future.delayed(const Duration(milliseconds: 600));
    widget.onRetry();
    if (mounted) setState(() => _loading = false);
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: SizeConfig.h(52),
      child: ElevatedButton(
        onPressed: _loading ? null : _handleRetry,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryColor,
          foregroundColor: Colors.white,
          disabledBackgroundColor: AppColors.primaryColor.withValues(
            alpha: 0.6,
          ),
          elevation: 0,
          shape: AppButtonStyles.roundedShape(),
        ),
        child: _loading
            ? SizedBox(
                width: SizeConfig.w(22),
                height: SizeConfig.w(22),
                child: CircularProgressIndicator(
                  strokeWidth: SizeConfig.w(2.5),
                  color: Colors.white,
                ),
              )
            : Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.refresh_rounded, size: SizeConfig.w(20)),
                  SizedBox(width: SizeConfig.w(8)),
                  Text(
                    AppLocalizations.of(context)!.error_retry,
                    style: CustomFont.cairoBold(
                      fontSize: SizeConfig.h(15),
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
