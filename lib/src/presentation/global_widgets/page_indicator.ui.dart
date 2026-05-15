import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart' show SizeExtension;
import 'package:get/get.dart';

class PageIndicatorUi extends StatelessWidget {
  const PageIndicatorUi({
    required this.length,
    required this.inactiveIndicatorColor,
    required this.currentPage,
    this.height = 4,
    this.minIndicatorWidth = 8,
    this.maxIndicatorWidth = 32,
    this.activeIndicatorColor,
    super.key,
  });

  final int length;
  final double currentPage;
  final double height;
  final double minIndicatorWidth;
  final double maxIndicatorWidth;
  final Color? activeIndicatorColor;
  final Color inactiveIndicatorColor;

  double normalizedPageIndexDiff(int index) {
    final normalDiff = (currentPage - index).abs();

    final wrapDiff = length - normalDiff;

    final shortest = normalDiff < wrapDiff ? normalDiff : wrapDiff;

    return shortest.clamp(0.0, 1.0);
  }

  bool shouldReceivePageChanges(int index) {
    final n = length;
    if (n <= 1) return index == 0;

    final curr = currentPage.floor() % n;
    final next = (curr + 1) % n;
    final prev = (curr - 1 + n) % n;

    return index == curr || index == next || index == prev;
  }

  double interpolatedIndicatorWidth(int index) {
    if (!shouldReceivePageChanges(index)) {
      return minIndicatorWidth;
    }

    return maxIndicatorWidth -
        (normalizedPageIndexDiff(index) * (maxIndicatorWidth - minIndicatorWidth)).clamp(
          0.0,
          maxIndicatorWidth - minIndicatorWidth,
        );
  }

  Color interpolatedIndicatorColor(int index) {
    if (activeIndicatorColor == null || !shouldReceivePageChanges(index)) {
      return inactiveIndicatorColor;
    }

    return Color.lerp(
          activeIndicatorColor,
          inactiveIndicatorColor,
          normalizedPageIndexDiff(index),
        ) ??
        inactiveIndicatorColor;
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      spacing: 4.r,
      children: List.generate(
        length,
        (index) {
          return AnimatedContainer(
            key: ValueKey(index),
            duration: 200.milliseconds,
            curve: Curves.fastEaseInToSlowEaseOut,
            width: interpolatedIndicatorWidth(index).r,
            height: height.r,
            alignment: index == length - 1 ? Alignment.centerRight : Alignment.centerLeft,
            decoration: ShapeDecoration(
              color: interpolatedIndicatorColor(index),
              shape: const StadiumBorder(),
            ),
          );
        },
      ),
    );
  }
}
