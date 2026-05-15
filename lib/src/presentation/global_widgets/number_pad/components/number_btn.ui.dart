import 'dart:ui' show lerpDouble;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart' show SizeExtension;
import 'package:get/get.dart';
import 'package:rovvo/src/presentation/resources/res.dart';
import 'package:rovvo/src/presentation/widgets.dart';

class NumberBtnUi extends StatefulWidget {
  const NumberBtnUi({
    required this.onTap,
    super.key,
    this.text,
    this.child,
    this.backgroundColor,
    this.isDisabled = false,
  }) : assert(
         text != null || child != null,
         'Either text or child should be provided',
       );

  final String? text;
  final VoidCallback? onTap;
  final Widget? child;
  final Color? backgroundColor;
  final bool isDisabled;

  @override
  State<NumberBtnUi> createState() => _NumberBtnUiState();
}

class _NumberBtnUiState extends State<NumberBtnUi> with SingleTickerProviderStateMixin {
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

    _scale = Tween<double>(begin: 1, end: 0.95).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeOut,
        reverseCurve: Curves.easeOut,
      ),
    );
  }

  Future<void> _handlePress() async {
    if (widget.isDisabled || !mounted) {
      return;
    }

    // Play the press animation fully (for taps & holds)
    await _controller.forward();
  }

  Future<void> _handleRelease() async {
    if (widget.isDisabled || !mounted) {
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
      behavior: HitTestBehavior.translucent,
      onTap: widget.onTap,
      onTapDown: (_) => _handlePress(),
      onTapUp: (_) => _handleRelease(),
      onTapCancel: _handleRelease,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (_, child) {
          const minScale = 0.95;
          const maxScale = 1.0;
          final normalizedScale = ((_scale.value - minScale) / (maxScale - minScale)).clamp(0.0, 1.0);

          final shadows = <BoxShadow>[
            BoxShadow(
              offset: Offset(0, lerpDouble(0, 5, normalizedScale)!),
              color: Color.lerp(
                Colors.transparent,
                AppColors.neutral950.withValues(alpha: 0.03),
                normalizedScale,
              )!,
              blurRadius: lerpDouble(0, 4, normalizedScale)!,
              spreadRadius: lerpDouble(0, 1, normalizedScale)!,
            ),
            BoxShadow(
              color: Color.lerp(
                Colors.transparent,
                AppColors.neutral950.withValues(alpha: 0.01),
                normalizedScale,
              )!,
              blurRadius: lerpDouble(0, 8, normalizedScale)!,
            ),
          ];

          return Transform.scale(
            scale: _scale.value,
            alignment: Alignment.bottomCenter,
            child: Container(
              height: (context.width > 638 ? 64.r : 60.r),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: widget.isDisabled ? <BoxShadow>[] : shadows,
                color: widget.isDisabled
                    ? context.backgroundDisabled
                    : (widget.backgroundColor ?? context.backgroundPrimary),
              ),
              child:
                  widget.child ??
                  Center(
                    child: widget.text!.contains('svg')
                        ? SvgAssetUi(
                            widget.text!,
                            height: 24,
                            width: 24,
                            color: widget.isDisabled ? context.contentDisabled : context.contentPrimary,
                          )
                        : TextUi.titleLarge(
                            widget.text!,
                            textAlign: TextAlign.center,
                            color: widget.isDisabled ? context.contentDisabled : context.contentPrimary,
                            fontWeight: FontWeight.w600,
                            height: widget.text!.length > 1
                                ? 1.2.r
                                : context.width > 638
                                ? (36 / 28)
                                : (56 / 28).r,
                          ),
                  ),
            ),
          );
        },
      ),
    );
  }
}
