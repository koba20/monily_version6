import 'dart:io' show Platform;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart' show SizeExtension;
import 'package:get/get.dart';

class BottomGap extends StatelessWidget {
  const BottomGap(
    this.size, {
    this.enableIOS = false,
    super.key,
  });

  final double size;
  final bool enableIOS;

  @override
  Widget build(BuildContext context) {
    final kBottomPadding = context.mediaQueryPadding.bottom;

    if (Platform.isIOS && !enableIOS && kBottomPadding != 0) {
      return const SizedBox.shrink();
    }

    return Gap(size);
  }
}

class Gap extends StatelessWidget {
  const Gap(
    this.size, {
    super.key,
  });

  const Gap.x4({Key? key}) : this(4, key: key);
  const Gap.x8({Key? key}) : this(8, key: key);
  const Gap.x16({Key? key}) : this(16, key: key);
  const Gap.x20({Key? key}) : this(20, key: key);
  const Gap.x24({Key? key}) : this(24, key: key);
  const Gap.x40({Key? key}) : this(40, key: key);
  const Gap.x56({Key? key}) : this(56, key: key);
  const Gap.x64({Key? key}) : this(64, key: key);
  const Gap.x72({Key? key}) : this(72, key: key);

  final double size;

  @override
  Widget build(BuildContext context) {
    final useResponsiveness = !Platform.isIOS || context.width > 638;
    return SizedBox(
      height: useResponsiveness ? size.r : size,
      width: useResponsiveness ? size.r : size,
    );
  }
}
