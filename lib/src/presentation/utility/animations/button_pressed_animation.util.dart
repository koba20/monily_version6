import 'package:easy_debounce/easy_throttle.dart' show EasyThrottle;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show HapticFeedback;

class ButtonPressAnimation extends StatefulWidget {
  const ButtonPressAnimation({
    required this.child,
    this.shrinkScale = kShrinkRatio,
    this.alignment = Alignment.center,
    this.onTap,
    this.behavior = HitTestBehavior.translucent,
    super.key,
  }) : assert(
         shrinkScale >= 0 && shrinkScale <= 1,
         'shrinkScale must be between 0 and 1',
       );

  const ButtonPressAnimation.noShrink({
    required this.child,
    super.key,
    this.behavior = HitTestBehavior.translucent,
    this.onTap,
  }) : shrinkScale = 1,
       alignment = Alignment.center;

  final Widget child;
  final double shrinkScale;
  final Alignment alignment;
  final VoidCallback? onTap;
  final HitTestBehavior behavior;

  static const kShrinkRatio = 0.95;

  @override
  State<ButtonPressAnimation> createState() => _ButtonPressAnimationState();
}

class _ButtonPressAnimationState extends State<ButtonPressAnimation> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scale;

  static const _pressDuration = Duration(milliseconds: 75);

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: _pressDuration,
      reverseDuration: const Duration(milliseconds: 120),
    );

    _scale = Tween<double>(begin: 1, end: widget.shrinkScale).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeOut,
        reverseCurve: Curves.easeOut,
      ),
    );
  }

  void _handlePress() {
    if (!mounted || widget.shrinkScale == 1) {
      return;
    }

    _controller.forward();
  }

  Future<void> _handleRelease() async {
    // check if animation is completed, if it's not wait till it's done before calling reverse
    if (!mounted || widget.shrinkScale == 1) {
      return;
    }

    // Ensure press animation completes
    if (_controller.status != AnimationStatus.completed) {
      await _controller.forward();
    }

    if (mounted) {
      await _controller.reverse();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  void setState(VoidCallback fn) {
    if (!mounted) return;
    super.setState(fn);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap == null
          ? null
          : () {
              EasyThrottle.throttle(
                '$hashCode',
                const Duration(milliseconds: 400),
                () async {
                  HapticFeedback.lightImpact().ignore();
                  widget.onTap?.call();
                },
              );
            },
      onTapDown: (_) => _handlePress(),
      onTapUp: (_) => _handleRelease(),
      onTapCancel: _handleRelease,
      behavior: widget.behavior,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (_, child) {
          return Transform.scale(
            scale: _scale.value,
            alignment: widget.alignment,
            child: child,
          );
        },
        child: widget.child,
      ),
    );
  }
}
