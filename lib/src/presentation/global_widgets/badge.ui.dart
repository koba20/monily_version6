import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart'
    show BorderRadiusExtension, EdgeInsetsExtension, SizeExtension;
import 'package:rovvo/src/data/enums/enums.dart';
import 'package:rovvo/src/presentation/resources/res.dart';
import 'package:rovvo/src/presentation/utility/animations/button_pressed_animation.util.dart';
import 'package:rovvo/src/presentation/widgets.dart';

class BadgeUi extends StatelessWidget {
  const BadgeUi({
    required this.label,
    this.labelGap = 4,
    this.size = BadgeSize.large,
    this.isSelected = false,
    this.useImplicitIconColor = false,
    super.key,
    this.labelStyle,
    this.labelWeight,
    this.leading,
    this.leadingIcon,
    this.trailingIcon,
    this.radius,
    this.onTap,
    this.onTrailingTap,
    this.selectedBackground,
    this.selectedBorderColor,
    this.selectedLabelColor,
    this.selectedIconColor,
    this.unselectedBackground,
    this.unselectedBorderColor,
    this.unselectedLabelColor,
    this.unselectedIconColor,
    this.trailingIconColor,
    this.leadingIconColor,
    this.padding,
    this.borderWidth = 0.5,
    this.maxLines = 2,
    this.shrinkOnTap = true,
    this.status,
    this.labelSpan,
    this.textAlign,
  });

  const BadgeUi.icon({
    required String icon,
    Color? iconColor,
    this.size = BadgeSize.large,
    this.isSelected = false,
    this.useImplicitIconColor = false,
    this.onTap,
    super.key,
    this.selectedBackground,
    this.selectedBorderColor,
    this.unselectedBackground,
    this.unselectedBorderColor,
    this.padding,
    this.borderWidth = 0.5,
    this.shrinkOnTap = true,
    this.status,
    this.textAlign,
  }) : label = '',
       labelStyle = null,
       labelSpan = null,
       labelGap = 0,
       leading = null,
       labelWeight = null,
       leadingIcon = icon,
       leadingIconColor = iconColor,
       trailingIcon = null,
       trailingIconColor = null,
       onTrailingTap = null,
       unselectedIconColor = null,
       unselectedLabelColor = null,
       selectedLabelColor = null,
       selectedIconColor = null,
       maxLines = null,
       radius = null;

  final String label;
  final TextSpan? labelSpan;
  final BadgeSize size;
  final bool isSelected;
  final double borderWidth;
  final bool useImplicitIconColor;
  final TextStyle? labelStyle;
  final FontWeight? labelWeight;
  final Color? selectedBackground;
  final Color? selectedBorderColor;
  final Color? selectedLabelColor;
  final Color? selectedIconColor;
  final Color? unselectedBackground;
  final Color? unselectedBorderColor;
  final Color? unselectedLabelColor;
  final Color? unselectedIconColor;
  final Widget? leading;
  final String? leadingIcon;
  final Color? leadingIconColor;
  final String? trailingIcon;
  final Color? trailingIconColor;
  final Radius? radius;
  final VoidCallback? onTap;
  final VoidCallback? onTrailingTap;
  final double labelGap;
  final EdgeInsets? padding;
  final bool shrinkOnTap;
  final UiStatusEnum? status;
  final TextAlign? textAlign;
  final int? maxLines;

  @override
  Widget build(BuildContext context) {
    final effectiveBgColor =
        status?.bgColor(context) ?? (isSelected ? selectedBackground : unselectedBackground ?? context.utilityGray50);

    final effectiveBorderColor =
        status?.borderColor(context) ??
        (isSelected ? selectedBorderColor ?? Colors.transparent : unselectedBorderColor ?? context.utilityGray100);

    final effectiveIconColor = status?.iconColor(context) ?? (isSelected ? selectedIconColor : unselectedIconColor);

    final isIconOnly = label.isEmpty && leadingIcon != null && trailingIcon == null && leading == null;

    final badge = AnimatedSize(
      duration: AppDurations.fast,
      reverseDuration: AppDurations.fast,
      curve: Curves.easeInOut,
      alignment: Alignment.centerRight,
      child: Container(
        alignment: isIconOnly ? Alignment.center : null,
        constraints: BoxConstraints(
          minHeight: size.height.r,
          minWidth: size.height.r,
        ),
        padding:
            padding ??
            EdgeInsets.symmetric(
              horizontal: size.isSmall ? 10 : 12,
              // vertical: size.isMedium ? 6 : 4,
            ).r,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.all(
            radius ?? const Radius.circular(AppRadius.pill),
          ).r,
          border: Border.all(
            width: borderWidth.r,
            color: effectiveBorderColor,
          ),
          color: effectiveBgColor,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (leading != null) ...[
              leading!,
              if (label.isNotEmpty || labelSpan != null) Gap(labelGap),
            ] else if (leadingIcon != null) ...[
              SvgAssetUi(
                leadingIcon!,
                height: size.iconSize,
                width: size.iconSize,
                color: useImplicitIconColor ? null : leadingIconColor ?? effectiveIconColor,
              ),
              if (label.isNotEmpty || labelSpan != null) ...[
                Gap(labelGap),
              ],
            ],
            if (label.isNotEmpty || labelSpan != null) ...[
              Flexible(
                child: TextUi(
                  label,
                  span: labelSpan,
                  textAlign: textAlign,
                  maxLines: maxLines,
                  overflow: TextOverflow.ellipsis,
                  style: (labelStyle ?? size.textStyle).copyWith(
                    fontWeight: labelWeight ?? FontWeight.w500,
                    color: status?.textColor(context) ?? (isSelected ? selectedLabelColor : unselectedLabelColor),
                  ),
                ),
              ),
            ],
            if (trailingIcon != null) ...[
              if (label.isNotEmpty || labelSpan != null) ...[
                Gap(labelGap),
              ],
              GestureDetector(
                onTap: onTrailingTap,
                child: SvgAssetUi(
                  trailingIcon!,
                  height: size.iconSize,
                  width: size.iconSize,
                  color: useImplicitIconColor ? null : trailingIconColor ?? effectiveIconColor,
                ),
              ),
            ],
          ],
        ),
      ),
    );

    if (onTap == null) {
      return badge;
    }

    return ButtonPressAnimation(
      onTap: onTap,
      shrinkScale: shrinkOnTap ? 0.95 : 1,
      child: badge,
    );
  }
}
