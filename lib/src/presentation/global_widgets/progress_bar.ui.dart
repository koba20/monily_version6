import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart' show BorderRadiusExtension, SizeExtension;
import 'package:rovvo/src/presentation/resources/res.dart';

class ProgressBarUi extends StatefulWidget {
  const ProgressBarUi({
    required this.currentIndex,
    required this.length,
    this.margin = const EdgeInsets.fromLTRB(16, 12, 16, 12),
    this.duration = AppDurations.slow,
    super.key,
  });

  final int currentIndex;
  final int length;
  final EdgeInsets margin;
  final Duration duration;

  @override
  State<ProgressBarUi> createState() => _ProgressBarUiState();
}

class _ProgressBarUiState extends State<ProgressBarUi> with SingleTickerProviderStateMixin {
  bool _isReverse = false;

  @override
  void didUpdateWidget(ProgressBarUi oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.currentIndex != oldWidget.currentIndex) {
      _isReverse = oldWidget.currentIndex > widget.currentIndex;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      spacing: 4.r,
      children: List.generate(
        widget.length,
        (index) {
          return SizedBox(
            height: 4.r,
            width: 24.r,
            child: ClipRRect(
              borderRadius: const BorderRadius.all(Radius.circular(16)).r,
              child: TweenAnimationBuilder<double>(
                key: ValueKey(widget.currentIndex),
                tween: _isReverse && (index == widget.currentIndex + 1)
                    ? Tween(begin: 1, end: 0)
                    : _isReverse && (index == widget.currentIndex)
                    ? Tween(begin: 1, end: 1)
                    : Tween(begin: 0, end: 1),
                duration: widget.duration,
                curve: Curves.fastEaseInToSlowEaseOut,
                builder: (context, value, child) {
                  return LinearProgressIndicator(
                    minHeight: 4.r,
                    value: _isReverse && (index == widget.currentIndex + 1) || index == widget.currentIndex
                        ? value
                        : index < widget.currentIndex
                        ? 1
                        : 0,
                    backgroundColor: context.backgroundInverse.withValues(alpha: 0.1),
                    valueColor: AlwaysStoppedAnimation(
                      context.contentBrand,
                    ),
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
