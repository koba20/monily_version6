import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart' show BorderRadiusExtension, SizeExtension;
import 'package:rovvo/src/presentation/resources/res.dart';
import 'package:rovvo/src/presentation/widgets.dart';

enum CheckBoxSize {
  small(16, 12),
  regular(20, 16)
  ;

  const CheckBoxSize(
    this.size,
    this.iconSize,
  );
  final double size;
  final double iconSize;

  bool get isSmall => this == CheckBoxSize.small;
}

class CheckBoxUi extends StatelessWidget {
  const CheckBoxUi({
    required this.onChanged,
    required this.value,
    super.key,
    this.size = CheckBoxSize.regular,
    this.isCircular = false,
    this.borderColor,
    this.valueColor,
  });

  const CheckBoxUi.circular({
    required ValueChanged<bool> onChanged,
    required bool value,
    CheckBoxSize size = CheckBoxSize.small,
    Color? borderColor,
    Color? valueColor,
    Key? key,
  }) : this(
         key: key,
         value: value,
         onChanged: onChanged,
         size: size,
         isCircular: true,
         valueColor: valueColor,
         borderColor: borderColor,
       );

  final ValueChanged<bool> onChanged;
  final bool value;
  final CheckBoxSize size;
  final bool isCircular;
  final Color? borderColor;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        onChanged(!value);
      },
      child: AnimatedContainer(
        duration: AppDurations.fast,
        height: size.size.r,
        width: size.size.r,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          borderRadius: isCircular ? null : AppRadius.radiusXs.r,
          shape: isCircular ? BoxShape.circle : BoxShape.rectangle,
          color: value ? valueColor ?? context.backgroundBrand : null,
          border: value
              ? null
              : Border.all(
                  width: 1.r,
                  color: borderColor ?? context.borderDisabled,
                ),
        ),
        child: AnimatedSwitcher(
          duration: AppDurations.fast,
          switchInCurve: Curves.easeInOut,
          layoutBuilder: (currentChild, previousChildren) {
            return Stack(
              alignment: Alignment.centerLeft,
              children: <Widget>[
                ...previousChildren,
                ?currentChild,
              ],
            );
          },
          transitionBuilder: (child, animation) {
            return FadeTransition(
              opacity: animation,
              child: SizeTransition(
                axis: Axis.horizontal,
                sizeFactor: animation,
                axisAlignment: -1,
                child: child,
              ),
            );
          },
          child: value
              ? Center(
                  child: SvgAssetUi(
                    AppIcons.check,
                    color: AppColors.white,
                    height: size.iconSize,
                    width: size.iconSize,
                  ),
                )
              : null,
        ),
      ),
    );
  }
}
