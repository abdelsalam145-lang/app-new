import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class MediaPickerAddCard extends StatelessWidget {
  final VoidCallback onTap;
  final String illustrationPath;
  final String label;

  const MediaPickerAddCard({
    super.key,
    required this.onTap,
    required this.illustrationPath,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    final pickerIconSize = SizeConfig.h(64);
    final pickerAssetSize = SizeConfig.h(24);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: SizeConfig.h(176),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(SizeConfig.w(22)),
        ),
        child: CustomPaint(
          painter: _DashedBorderPainter(
            color: AppColors.dividerColor,
            radius: SizeConfig.w(22),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: SizeConfig.w(20)),
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: pickerIconSize,
                    height: pickerIconSize,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.dividerColor),
                    ),
                    child: Center(
                      child: SvgPicture.asset(
                        illustrationPath,
                        width: pickerAssetSize,
                        height: pickerAssetSize,
                        colorFilter: const ColorFilter.mode(
                          AppColors.primaryColor,
                          BlendMode.srcIn,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: SizeConfig.h(14)),
                  Text(
                    label,
                    textAlign: TextAlign.center,
                    style: CustomFont.cairoBold(
                      fontSize: SizeConfig.h(14),
                      color: AppColors.primaryColor,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _DashedBorderPainter extends CustomPainter {
  final Color color;
  final double radius;

  _DashedBorderPainter({required this.color, required this.radius});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;

    const dashWidth = 8.0;
    const dashSpace = 5.0;
    final rrect = RRect.fromRectAndRadius(
      Rect.fromLTWH(0, 0, size.width, size.height),
      Radius.circular(radius),
    );
    final path = Path()..addRRect(rrect);
    final pathMetrics = path.computeMetrics();

    for (final metric in pathMetrics) {
      var distance = 0.0;
      while (distance < metric.length) {
        final extractPath = metric.extractPath(distance, distance + dashWidth);
        canvas.drawPath(extractPath, paint);
        distance += dashWidth + dashSpace;
      }
    }
  }

  @override
  bool shouldRepaint(_DashedBorderPainter oldDelegate) =>
      oldDelegate.color != color || oldDelegate.radius != radius;
}
