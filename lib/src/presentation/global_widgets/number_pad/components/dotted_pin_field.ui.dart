import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart' show SizeExtension;
import 'package:rovvo/src/presentation/resources/res.dart';

class DottedPinFieldUi extends StatefulWidget {
  const DottedPinFieldUi({
    required this.value,
    this.length = 4,
    this.hasError = false,
    this.isLoading = false,
    super.key,
  });

  final String value;
  final int length;
  final bool hasError;
  final bool isLoading;

  @override
  State<DottedPinFieldUi> createState() => _DottedPinFieldUiState();
}

class _DottedPinFieldUiState extends State<DottedPinFieldUi> with SingleTickerProviderStateMixin {
  late AnimationController _loadingController;

  @override
  void initState() {
    super.initState();
    _loadingController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    if (widget.isLoading) {
      _loadingController.repeat();
    }
  }

  @override
  void didUpdateWidget(DottedPinFieldUi oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isLoading && !oldWidget.isLoading) {
      _loadingController.repeat();
    } else if (!widget.isLoading && oldWidget.isLoading) {
      _loadingController
        ..stop()
        ..reset();
    }
  }

  @override
  void dispose() {
    _loadingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dotSize = 16.r;
    final spacing = 24.r;

    if (widget.isLoading && widget.value.isNotEmpty) {
      return SizedBox(
        height: dotSize,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(widget.length, (index) {
            return AnimatedBuilder(
              animation: _loadingController,
              builder: (context, child) {
                final delay = index / widget.length;
                final progress = (_loadingController.value - delay) % 1.0;
                final scale = 1.0 + (0.4 * _pulse(progress));
                final opacity = 0.4 + (0.6 * _pulse(progress));

                return Padding(
                  padding: EdgeInsets.only(left: index > 0 ? spacing : 0),
                  child: Transform.scale(
                    scale: scale,
                    child: Opacity(
                      opacity: opacity,
                      child: child,
                    ),
                  ),
                );
              },
              child: Container(
                width: dotSize,
                height: dotSize,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: context.contentBrand,
                ),
              ),
            );
          }),
        ),
      );
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          height: dotSize,
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(widget.value.length, (index) {
                return TweenAnimationBuilder<double>(
                  key: ValueKey(index),
                  tween: Tween(begin: 0, end: 1),
                  duration: Duration(milliseconds: 150 + (index * 20)),
                  curve: Curves.easeOutBack,
                  builder: (context, value, child) {
                    return Padding(
                      padding: EdgeInsets.only(left: index > 0 ? spacing : 0),
                      child: Transform.scale(
                        scale: value,
                        child: Opacity(
                          opacity: value.clamp(0.0, 1.0),
                          child: child,
                        ),
                      ),
                    );
                  },
                  child: Container(
                    width: dotSize,
                    height: dotSize,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: widget.hasError
                          ? context.contentNegative.withValues(alpha: 0.6)
                          : context.backgroundInverse.withValues(alpha: 0.8),
                    ),
                  ),
                );
              }),
            ),
          ),
        ),
      ],
    );
  }

  double _pulse(double t) {
    // Creates a smooth pulse that goes up and down
    if (t < 0.5) {
      return 2 * t;
    } else {
      return 2 * (1 - t);
    }
  }
}
