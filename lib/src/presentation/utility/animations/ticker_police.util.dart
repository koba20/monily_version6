import 'package:flutter/material.dart';
import 'package:visibility_detector/visibility_detector.dart';

class OnScreenTickerMode extends StatefulWidget {
  const OnScreenTickerMode({
    required this.child,
    this.visibilityThreshold = 0.05,
    this.onVisibilityChanged,
    super.key,
  });

  final Widget child;
  final double visibilityThreshold;
  final ValueChanged<bool>? onVisibilityChanged;

  @override
  State<OnScreenTickerMode> createState() => _OnScreenTickerModeState();
}

class _OnScreenTickerModeState extends State<OnScreenTickerMode> {
  bool _isVisible = true;

  @override
  void setState(VoidCallback fn) {
    if (!mounted) return;
    super.setState(fn);
  }

  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: ObjectKey(this),
      onVisibilityChanged: (info) {
        final visible = info.visibleFraction > widget.visibilityThreshold;
        if (visible != _isVisible) {
          setState(() => _isVisible = visible);
          widget.onVisibilityChanged?.call(visible);
        }
      },
      child: TickerMode(
        enabled: _isVisible,
        child: widget.child,
      ),
    );
  }
}
