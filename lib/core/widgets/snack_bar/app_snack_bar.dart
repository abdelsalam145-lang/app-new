import 'dart:async';

import 'package:asemaa_elkoon/core/constants/theme/snack_bar_styles.dart';
import 'package:asemaa_elkoon/core/widgets/snack_bar/snack_bar_content.dart';
import 'package:asemaa_elkoon/core/widgets/snack_bar/snack_bar_type.dart';
import 'package:flutter/material.dart';

abstract final class AppSnackBar {
  static OverlayEntry? _currentEntry;

  static void show({
    required BuildContext context,
    required String message,
    String? title,
    SnackBarType type = SnackBarType.info,
  }) {
    final overlay = Overlay.maybeOf(context, rootOverlay: true);
    if (overlay == null) return;

    _removeCurrentEntry();

    final textDirection = Directionality.maybeOf(context) ?? TextDirection.ltr;
    late final OverlayEntry entry;
    entry = OverlayEntry(
      builder: (overlayContext) => _OverlaySnackBar(
        message: message,
        title: title,
        type: type,
        textDirection: textDirection,
        onDismissed: () => _removeEntry(entry),
      ),
    );

    _currentEntry = entry;
    overlay.insert(entry);
  }

  static void success(BuildContext context, String message, {String? title}) {
    show(
      context: context,
      message: message,
      title: title,
      type: SnackBarType.success,
    );
  }

  static void error(BuildContext context, String message, {String? title}) {
    show(
      context: context,
      message: message,
      title: title,
      type: SnackBarType.error,
    );
  }

  static void warning(BuildContext context, String message, {String? title}) {
    show(
      context: context,
      message: message,
      title: title,
      type: SnackBarType.warning,
    );
  }

  static void info(BuildContext context, String message, {String? title}) {
    show(
      context: context,
      message: message,
      title: title,
      type: SnackBarType.info,
    );
  }

  static void _removeCurrentEntry() {
    _removeEntry(_currentEntry);
  }

  static void _removeEntry(OverlayEntry? entry) {
    if (entry == null) return;
    if (identical(_currentEntry, entry)) {
      _currentEntry = null;
    }
    if (entry.mounted) {
      entry.remove();
    }
  }
}

class _OverlaySnackBar extends StatefulWidget {
  final String message;
  final String? title;
  final SnackBarType type;
  final TextDirection textDirection;
  final VoidCallback onDismissed;

  const _OverlaySnackBar({
    required this.message,
    required this.title,
    required this.type,
    required this.textDirection,
    required this.onDismissed,
  });

  @override
  State<_OverlaySnackBar> createState() => _OverlaySnackBarState();
}

class _OverlaySnackBarState extends State<_OverlaySnackBar>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _opacity;
  late final Animation<Offset> _slide;
  Timer? _dismissTimer;
  bool _isDismissing = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 280),
      reverseDuration: const Duration(milliseconds: 180),
    );
    final curve = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutCubic,
      reverseCurve: Curves.easeInCubic,
    );
    _opacity = Tween<double>(begin: 0, end: 1).animate(curve);
    _slide = Tween<Offset>(
      begin: const Offset(0, -0.12),
      end: Offset.zero,
    ).animate(curve);

    unawaited(_controller.forward());
    _dismissTimer = Timer(SnackBarStyles.displayDuration, _dismiss);
  }

  Future<void> _dismiss() async {
    if (_isDismissing) return;
    _isDismissing = true;
    if (mounted) {
      await _controller.reverse();
    }
    widget.onDismissed();
  }

  @override
  void dispose() {
    _dismissTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: IgnorePointer(
        ignoring: true,
        child: SafeArea(
          minimum: SnackBarStyles.overlayPadding(context),
          child: Align(
            alignment: Alignment.topCenter,
            child: FadeTransition(
              opacity: _opacity,
              child: SlideTransition(
                position: _slide,
                child: Material(
                  color: Colors.transparent,
                  child: Directionality(
                    textDirection: widget.textDirection,
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 560),
                      child: SnackBarContent(
                        message: widget.message,
                        title: widget.title,
                        type: widget.type,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
