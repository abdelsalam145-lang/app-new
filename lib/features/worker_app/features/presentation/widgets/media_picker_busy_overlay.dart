import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:flutter/material.dart';

class MediaPickerBusyOverlay extends StatelessWidget {
  const MediaPickerBusyOverlay({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: AbsorbPointer(
        absorbing: true,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.44),
            borderRadius: BorderRadius.circular(SizeConfig.w(22)),
          ),
          child: const SizedBox.expand(),
        ),
      ),
    );
  }
}
