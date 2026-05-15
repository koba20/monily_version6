import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';
import 'package:rovvo/src/presentation/resources/res.dart';

class SkeletonContainer extends StatelessWidget {
  const SkeletonContainer({
    this.height,
    this.width,
    this.isCircle = false,
    this.borderRadius = AppRadius.radiusS,
    this.color,
    this.highlightColor,
    super.key,
  });
  final double? height;
  final double? width;
  final bool isCircle;
  final BorderRadius borderRadius;
  final Color? color;
  final Color? highlightColor;

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: color ?? context.backgroundDisabled.withValues(alpha: .35),
      highlightColor: highlightColor ?? context.backgroundDisabled.withValues(alpha: .2),
      period: const Duration(seconds: 2),
      child: Container(
        height: height,
        width: width,
        decoration: BoxDecoration(
          color: color ?? context.backgroundDisabled.withValues(alpha: .35),
          shape: isCircle ? BoxShape.circle : BoxShape.rectangle,
          borderRadius: isCircle ? null : borderRadius.r,
        ),
      ),
    );
  }
}
