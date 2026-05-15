import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart' show EdgeInsetsExtension, SizeExtension;
import 'package:rovvo/src/presentation/resources/res.dart';
import 'package:rovvo/src/presentation/utility/animations/button_pressed_animation.util.dart';
import 'package:rovvo/src/presentation/widgets.dart';

class ListItemUi extends StatelessWidget {
  const ListItemUi({
    this.title,
    this.titleWidget,
    this.titleWeight = FontWeight.w500,
    this.titleTag,
    this.titleColor,
    this.subtitle,
    this.subtitleWidget,
    this.subtitleColor,
    super.key,
    this.icon,
    this.iconColor,
    this.disabled = false,
    this.isLoading = false,
    this.border,
    this.leading,
    this.titleStyle,
    this.subtitleStyle,
    this.trailing,
    this.onTap,
    this.showArrowIcon = false,
    this.crossAxisAlignment = CrossAxisAlignment.center,
    this.iconSize = 16,
    this.horizontalPadding = 0,
    this.verticalPadding = 12,
    this.subtitleTopGap = 0,
    this.iconBackgroundColor,
    this.showBorder = false,
    this.iconHasBg = false,
    this.useImplicitIconColor = false,
    this.iconPadding,
  });

  final String? title;
  final Widget? titleTag;
  final FontWeight titleWeight;
  final Color? titleColor;
  final String? subtitle;
  final Widget? subtitleWidget;
  final Widget? titleWidget;
  final Color? subtitleColor;
  final String? icon;
  final bool iconHasBg;
  final Color? iconColor;
  final double iconSize;
  final bool disabled;
  final bool isLoading;
  final BoxBorder? border;
  final Widget? leading;
  final Widget? trailing;
  final TextStyle? titleStyle;
  final TextStyle? subtitleStyle;
  final VoidCallback? onTap;
  final CrossAxisAlignment crossAxisAlignment;
  final bool showArrowIcon;
  final double verticalPadding;
  final double horizontalPadding;
  final double subtitleTopGap;
  final Color? iconBackgroundColor;
  final bool useImplicitIconColor;
  final bool showBorder;
  final EdgeInsets? iconPadding;

  @override
  Widget build(BuildContext context) {
    final effIconColor = useImplicitIconColor
        ? null
        : (disabled || isLoading ? context.contentDisabled : iconColor ?? context.contentBrand);

    final iconWidget = icon != null
        ? (icon!.endsWith('.riv'))
              ? RiveAssetUi(
                  icon!,
                  width: iconSize,
                  height: iconSize,
                )
              : (icon!.endsWith('.json'))
              ? LottieAssetUi(
                  icon!,
                  width: iconSize,
                  height: iconSize,
                )
              : (icon!.endsWith('.svg'))
              ? SvgAssetUi(
                  icon!,
                  color: effIconColor,
                  width: iconSize,
                  height: iconSize,
                )
              : Image.asset(
                  icon!,
                  width: iconSize,
                  height: iconSize,
                  color: effIconColor,
                )
        : null;
    return ButtonPressAnimation.noShrink(
      onTap: disabled || isLoading ? null : onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          vertical: verticalPadding,
          horizontal: horizontalPadding,
        ).r,
        decoration: BoxDecoration(
          border: showBorder
              ? Border(
                  bottom: BorderSide(
                    color: context.borderTertiary,
                    width: 0.5.r,
                  ),
                )
              : border,
        ),
        child: Row(
          crossAxisAlignment: crossAxisAlignment,
          children: [
            if (icon != null) ...[
              if (iconHasBg) ...[
                Container(
                  padding: iconPadding ?? const EdgeInsets.all(12).r,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: (disabled || isLoading
                        ? context.backgroundDisabled
                        : iconBackgroundColor ?? context.utilityBrand50),
                  ),
                  child: Center(
                    child: iconWidget,
                  ),
                ),
              ] else ...[
                ?iconWidget,
              ],
              const Gap(8),
            ] else if (leading != null) ...[
              leading!,
              const Gap(8),
            ],
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (titleWidget != null) ...[
                    titleWidget!,
                  ] else ...[
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (title?.isNotEmpty ?? false) ...[
                          Flexible(
                            child: TextUi(
                              title ?? '',
                              maxLines: 3,
                              overflow: TextOverflow.ellipsis,
                              height: titleStyle?.height,
                              style: (titleStyle ?? AppTypography.bodyMedium).copyWith(
                                fontWeight: titleWeight,
                                color: disabled || isLoading
                                    ? context.contentDisabled
                                    : titleColor ?? context.contentPrimary,
                              ),
                            ),
                          ),
                        ],
                        if (titleTag != null) ...[
                          const Gap(8),
                          IgnorePointer(child: titleTag),
                        ],
                      ],
                    ),
                  ],
                  if (subtitleWidget != null) ...[
                    if (title?.isNotEmpty ?? false) ...[
                      Gap(subtitleTopGap),
                    ],
                    subtitleWidget!,
                  ] else if (subtitle?.isNotEmpty ?? false) ...[
                    if (title?.isNotEmpty ?? false) ...[
                      Gap(subtitleTopGap),
                    ],
                    subtitleWidget ??
                        TextUi(
                          subtitle!,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: subtitleStyle ?? AppTypography.bodySmall,
                          color: disabled || isLoading
                              ? context.contentDisabled
                              : subtitleColor ?? context.contentTertiary,
                        ),
                  ],
                ],
              ),
            ),
            if (isLoading) ...[
              const Gap(8),
              CircularProgressLoaderUi(
                color: context.contentBrand,
              ),
            ] else if (trailing != null) ...[
              const Gap(8),
              trailing!,
            ],
            if (showArrowIcon) ...[
              const Gap(8),
              SvgAssetUi(
                AppIcons.rightArrow,
                height: 16,
                width: 16,
                color: disabled ? context.contentDisabled : context.contentTertiary,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
