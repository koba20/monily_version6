import 'dart:io' show Platform;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart' show SizeExtension;
import 'package:rovvo/src/presentation/resources/res.dart';

class CircularProgressLoaderUi extends StatelessWidget {
  const CircularProgressLoaderUi({
    this.size = 16,
    this.color,
    this.alignment = Alignment.center,
    super.key,
  });

  final int size;
  final Color? color;
  final Alignment alignment;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: alignment,
      child: SizedBox.square(
        dimension: size.r,
        child: CircularProgressIndicator.adaptive(
          backgroundColor: Platform.isIOS ? color ?? context.contentBrand : null,
          strokeWidth: 2.r,
          constraints: BoxConstraints.tight(
            Size.square(size.r),
          ),
          valueColor: AlwaysStoppedAnimation(
            color ?? context.contentBrand,
          ),
        ),
      ),
    );
  }
}
