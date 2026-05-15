import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rovvo/src/presentation/resources/res.dart';
import 'package:rovvo/src/presentation/widgets.dart';

class CircularProgressIndicatorUi extends StatelessWidget {
  const CircularProgressIndicatorUi({
    required this.current,
    required this.total,
    super.key,
    this.size = 80.0,
    this.textStyle,
    this.progressColor,
    this.backgroundColor,
    this.textColor,
  });

  final int current;
  final int total;
  final double size;
  final TextStyle? textStyle;
  final Color? progressColor;
  final Color? backgroundColor;
  final Color? textColor;

  @override
  Widget build(BuildContext context) {
    final percent = (current / total).clamp(0.0, 1.0);

    return SizedBox(
      width: size.r,
      height: size.r,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CustomPaint(
            size: Size(size.r, size.r),
            painter: _PartialArcPainter(
              context: context,
              percent: percent,
              progressColor: progressColor,
              backgroundColor: backgroundColor,
            ),
          ),
          TextUi(
            '$current/$total',
            style: textStyle ?? AppTypography.titleMedium,
            color: textColor,
            fontWeight: FontWeight.w600,
          ),
        ],
      ),
    );
  }
}

class _PartialArcPainter extends CustomPainter {
  _PartialArcPainter({
    required this.percent,
    required this.context,
    this.progressColor,
    this.backgroundColor,
  });

  final double percent;
  final BuildContext context;
  final Color? progressColor;
  final Color? backgroundColor;

  @override
  void paint(Canvas canvas, Size size) {
    final strokeWidth = 6.r;
    final center = size.center(Offset.zero);
    final radius = (size.width / 2) - strokeWidth / 2;

    // Arc configuration
    const totalSweep = 3 * pi / 2; // 270 degrees
    const startAngle = pi * 0.75; // starts from bottom-left

    final backgroundPaint = Paint()
      ..color = backgroundColor ?? context.backgroundPrimary
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    final progressPaint = Paint()
      ..color = progressColor ?? context.contentBrand
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    // Draw background arc (full 270°)
    canvas
      ..drawArc(
        Rect.fromCircle(center: center, radius: radius),
        startAngle,
        totalSweep,
        false,
        backgroundPaint,
      )
      ..drawArc(
        Rect.fromCircle(center: center, radius: radius),
        startAngle,
        totalSweep * percent,
        false,
        progressPaint,
      );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
