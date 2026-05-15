import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart' show SizeExtension;
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class SvgAssetUi extends StatelessWidget {
  const SvgAssetUi(
    this.icon, {
    this.color,
    this.width,
    this.height,
    this.alignment = Alignment.center,
    this.fit = BoxFit.contain,
    this.useResponsiveness = true,
    super.key,
  });

  final String icon;
  final double? height;
  final double? width;
  final bool useResponsiveness;
  final Color? color;
  final Alignment alignment;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    if (icon.isURL) {
      return SvgPicture.network(
        icon,
        height: useResponsiveness ? height?.r : height,
        width: useResponsiveness ? width?.r : width,
        fit: fit,
        alignment: alignment,
        errorBuilder: (_, _, _) => const SizedBox.shrink(),
        colorFilter: color == null
            ? null
            : ColorFilter.mode(
                color!,
                BlendMode.srcIn,
              ),
      );
    }

    return SvgPicture.asset(
      icon,
      height: useResponsiveness ? height?.r : height,
      width: useResponsiveness ? width?.r : width,
      fit: fit,
      alignment: alignment,
      errorBuilder: (_, _, _) => const SizedBox.shrink(),
      colorFilter: color == null
          ? null
          : ColorFilter.mode(
              color!,
              BlendMode.srcIn,
            ),
    );
  }
}
