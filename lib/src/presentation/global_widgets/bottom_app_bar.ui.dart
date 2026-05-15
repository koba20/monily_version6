import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart' show EdgeInsetsExtension, SizeExtension;
import 'package:get/get.dart';
import 'package:rovvo/src/presentation/resources/res.dart';
import 'package:rovvo/src/presentation/widgets.dart';

class BottomAppBarUi extends StatelessWidget {
  const BottomAppBarUi({
    required this.children,
    this.backgroundColor,
    this.padding,
    this.crossAxisAlignment = CrossAxisAlignment.stretch,
    this.showBorder = false,
    super.key,
  });

  final List<Widget> children;
  final Color? backgroundColor;
  final EdgeInsets? padding;
  final bool showBorder;
  final CrossAxisAlignment crossAxisAlignment;

  @override
  Widget build(BuildContext context) {
    if (children.isEmpty) {
      return const SizedBox.shrink();
    }

    return Container(
      padding:
          padding ??
          const EdgeInsets.all(16).r.copyWith(
            bottom: context.mediaQueryPadding.bottom,
          ),
      decoration: BoxDecoration(
        color: backgroundColor,
        border: showBorder
            ? Border(
                top: BorderSide(
                  width: 0.5.r,
                  color: context.borderPrimary,
                ),
              )
            : null,
      ),
      child: Column(
        crossAxisAlignment: crossAxisAlignment,
        mainAxisSize: MainAxisSize.min,
        children: [
          ...children,
          const Gap(16),
        ],
      ),
    );
  }
}
