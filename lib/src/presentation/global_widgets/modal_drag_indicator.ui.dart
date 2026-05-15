import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart' show EdgeInsetsExtension, SizeExtension;
import 'package:rovvo/src/presentation/themes/app.theme.dart';

class ModalDragIndicatorUi extends StatelessWidget {
  const ModalDragIndicatorUi({
    super.key,
    this.color,
  });
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 36.w,
      height: 5.h,
      margin: const EdgeInsets.only(
        top: 8,
      ).r,
      decoration: ShapeDecoration(
        shape: const StadiumBorder(),
        color: color ?? context.backgroundHover,
      ),
    );
  }
}
