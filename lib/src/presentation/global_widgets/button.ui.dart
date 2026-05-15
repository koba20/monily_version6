import 'dart:async' show unawaited;

import 'package:easy_debounce/easy_throttle.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show HapticFeedback;
import 'package:flutter_screenutil/flutter_screenutil.dart' show EdgeInsetsExtension, SizeExtension;
import 'package:rovvo/src/data/enums/enums.dart';
import 'package:rovvo/src/domain/extensions/extensions.dart';
import 'package:rovvo/src/presentation/resources/res.dart';
import 'package:rovvo/src/presentation/utility/animations/button_pressed_animation.util.dart';
import 'package:rovvo/src/presentation/utility/ui_helpers.utils.dart';
import 'package:rovvo/src/presentation/widgets.dart';

class ButtonUi extends StatelessWidget {
  const ButtonUi._({
    required this.type,
    this.text,
    this.span,
    this.onPressed,
    this.backgroundColor,
    this.disabledBgColor,
    this.disabledFgColor,
    this.borderColor,
    this.foregroundColor,
    this.iconColor,
    this.padding,
    this.icon,
    this.leadingIcon,
    this.customText,
    this.loading = false,
    this.isLink = false,
    this.size = ButtonSize.large,
    this.isDestructive = false,
    this.showInkResponse = true,
    this.isIconOnly = false,
    this.shrinkWrap = false,
    this.buttonTag,
    this.buttonThrottleDuration,
    this.applyIconColor = true,
    this.tapTargetSize,
    this.textDecoration,
    this.maxLines,
    this.iconBuilder,
    this.backgroundGradient,
    super.key,
  }) : assert(
         !isIconOnly || icon != null,
         'If button instance is icon only, always provide icon',
       ),

       assert(
         isIconOnly || customText != null || (span != null && text == null) || (span == null && text != null),
         'Only provide either span or text not both at the same time',
       );

  const ButtonUi.primary({
    String? text,
    VoidCallback? onPressed,
    ButtonSize size = ButtonSize.large,
    Color? foregroundColor,
    Color? backgroundColor,
    Color? disabledBgColor,
    Color? disabledFgColor,
    Color? borderColor,
    EdgeInsetsGeometry? padding,
    bool loading = false,
    bool isDestructive = false,
    bool isIconOnly = false,
    bool shrinkWrap = false,
    bool showInkResponse = true,
    String? icon,
    String? leadingIcon,
    Widget? customText,
    TextSpan? span,
    String? buttonTag,
    Duration? buttonThrottleDuration,
    bool applyIconColor = true,
    Color? iconColor,
    int? maxLines,
    Key? key,
    Gradient? backgroundGradient,
  }) : this._(
         key: key,
         text: text,
         type: ButtonType.primary,
         onPressed: onPressed,
         size: size,
         loading: loading,
         customText: customText,
         foregroundColor: foregroundColor,
         icon: icon,
         leadingIcon: leadingIcon,
         padding: padding,
         isDestructive: isDestructive,
         backgroundColor: backgroundColor,
         disabledBgColor: disabledBgColor,
         disabledFgColor: disabledFgColor,
         borderColor: borderColor,
         isIconOnly: isIconOnly,
         shrinkWrap: shrinkWrap,
         showInkResponse: showInkResponse,
         span: span,
         buttonTag: buttonTag,
         buttonThrottleDuration: buttonThrottleDuration,
         applyIconColor: applyIconColor,
         iconColor: iconColor,
         maxLines: maxLines,
         backgroundGradient: backgroundGradient,
       );

  const ButtonUi.secondary({
    String? text,
    VoidCallback? onPressed,
    ButtonSize size = ButtonSize.large,
    bool isGrayScale = false,
    Color? foregroundColor,
    Color? backgroundColor,
    Color? disabledBgColor,
    Color? disabledFgColor,
    Color? borderColor,
    EdgeInsetsGeometry? padding,
    bool loading = false,
    bool isDestructive = false,
    bool isIconOnly = false,
    bool shrinkWrap = false,
    bool showInkResponse = true,
    String? icon,
    String? leadingIcon,
    Widget? customText,
    TextSpan? span,
    String? buttonTag,
    Duration? buttonThrottleDuration,
    bool applyIconColor = true,
    Color? iconColor,
    int? maxLines,
    Key? key,
    Gradient? backgroundGradient,
  }) : this._(
         key: key,
         text: text,
         type: isGrayScale ? ButtonType.secondaryGray : ButtonType.secondaryColor,
         onPressed: onPressed,
         size: size,
         loading: loading,
         customText: customText,
         foregroundColor: foregroundColor,
         icon: icon,
         leadingIcon: leadingIcon,
         padding: padding,
         isDestructive: isDestructive,
         backgroundColor: backgroundColor,
         disabledBgColor: disabledBgColor,
         disabledFgColor: disabledFgColor,
         borderColor: borderColor,
         isIconOnly: isIconOnly,
         shrinkWrap: shrinkWrap,
         showInkResponse: showInkResponse,
         span: span,
         buttonTag: buttonTag,
         buttonThrottleDuration: buttonThrottleDuration,
         applyIconColor: applyIconColor,
         iconColor: iconColor,
         maxLines: maxLines,
         backgroundGradient: backgroundGradient,
       );

  const ButtonUi.tertiary({
    String? text,
    VoidCallback? onPressed,
    ButtonSize size = ButtonSize.small,
    bool isLink = false,
    bool isGrayScale = false,
    Color? foregroundColor,
    Color? backgroundColor,
    Color? disabledBgColor,
    Color? disabledFgColor,
    Color? borderColor,
    EdgeInsetsGeometry? padding,
    bool loading = false,
    bool isDestructive = false,
    bool isIconOnly = false,
    bool showInkResponse = true,
    String? icon,
    String? leadingIcon,
    Widget? customText,
    TextSpan? span,
    String? buttonTag,
    Duration? buttonThrottleDuration,
    bool applyIconColor = true,
    Color? iconColor,
    int? maxLines,
    Key? key,
    Gradient? backgroundGradient,
    Widget Function(Widget child)? iconBuilder,
  }) : this._(
         key: key,
         text: text,
         type: isGrayScale ? ButtonType.tertiaryGray : ButtonType.tertiaryColor,
         onPressed: onPressed,
         size: size,
         loading: loading,
         customText: customText,
         foregroundColor: foregroundColor,
         textDecoration: isLink ? TextDecoration.underline : null,
         icon: icon,
         isLink: isLink,
         leadingIcon: leadingIcon,
         isDestructive: isDestructive,
         backgroundColor: isIconOnly ? backgroundColor : null,
         disabledBgColor: disabledBgColor,
         disabledFgColor: disabledFgColor,
         borderColor: borderColor,
         isIconOnly: isIconOnly,
         shrinkWrap: !isIconOnly,
         showInkResponse: showInkResponse,
         padding: padding,
         span: span,
         buttonTag: buttonTag,
         buttonThrottleDuration: buttonThrottleDuration,
         applyIconColor: applyIconColor,
         iconColor: iconColor,
         maxLines: maxLines,
         iconBuilder: iconBuilder,
         backgroundGradient: backgroundGradient,
       );

  final String? text;
  final ButtonType type;
  final VoidCallback? onPressed;
  final ButtonSize size;
  final Color? foregroundColor;
  final Color? iconColor;
  final Color? backgroundColor;
  final Color? disabledBgColor;
  final Color? disabledFgColor;
  final Color? borderColor;
  final EdgeInsetsGeometry? padding;
  final bool isDestructive;
  final bool loading;
  final String? icon;
  final String? leadingIcon;
  final Widget? customText;
  final bool showInkResponse;
  final bool isIconOnly;
  final bool shrinkWrap;
  final TextSpan? span;
  final String? buttonTag;
  final Duration? buttonThrottleDuration;
  final bool applyIconColor;
  final MaterialTapTargetSize? tapTargetSize;
  final TextDecoration? textDecoration;
  final int? maxLines;
  final bool isLink;
  final Widget Function(Widget child)? iconBuilder;
  final Gradient? backgroundGradient;

  @override
  Widget build(BuildContext context) {
    final effectiveHeight = type.isTertiary && !isIconOnly
        ? size.isLarge
              ? 28.r
              : 20.r
        : size.height.r;

    final hasLabel = customText != null || (text?.isNotEmpty ?? false);

    final effectiveWidth = effectiveHeight + (hasLabel ? (size.horizontalPadding * 2) : 0);

    final effectiveForegroundColor =
        foregroundColor ??
        (type.isPrimary
            ? AppColors.white
            : isDestructive
            ? context.contentNegative
            : context.contentPrimary);

    return ButtonPressAnimation(
      child: SizedBox(
        height: effectiveHeight,
        width: isIconOnly ? effectiveHeight : null,
        child: TextButton(
          onPressed: onPressed == null
              ? null
              : () async {
                  if (!loading) {
                    await Future<void>.delayed(
                      const Duration(milliseconds: 100),
                      // little delay to show button press animation
                      () {
                        // throttle to discard spam taps
                        EasyThrottle.throttle(
                          buttonTag ?? '${(isIconOnly ? icon : text) ?? 'button_component_'}$hashCode',
                          buttonThrottleDuration ?? AppDurations.slower,
                          () async {
                            unawaited(HapticFeedback.mediumImpact());
                            onPressed?.call();
                          },
                        );
                      },
                    );
                  }
                },
          style: ButtonStyle(
            tapTargetSize: tapTargetSize,
            alignment: Alignment.center,
            overlayColor: showInkResponse ? WidgetStateProperty.all(Colors.transparent) : null,
            elevation: WidgetStateProperty.all(0),
            visualDensity: VisualDensity.adaptivePlatformDensity,
            padding: WidgetStateProperty.all(
              type.isTertiary || isIconOnly
                  ? EdgeInsets.zero
                  : padding ??
                        EdgeInsets.symmetric(
                          horizontal: size.horizontalPadding, // as little as possible so text doesn't clip/touch edges
                        ).r,
            ),
            maximumSize: !isIconOnly && (type.isTertiary || shrinkWrap)
                ? null
                : WidgetStateProperty.all(
                    isIconOnly
                        ? Size.square(effectiveHeight)
                        : shrinkWrap
                        ? Size(effectiveWidth, effectiveHeight)
                        : Size.fromHeight(effectiveHeight),
                  ),
            fixedSize: isIconOnly
                ? WidgetStateProperty.all(
                    Size.square(effectiveHeight),
                  )
                : null,
            minimumSize: !isIconOnly && (type.isTertiary || shrinkWrap)
                ? null
                : WidgetStateProperty.all(
                    Size.square(effectiveHeight),
                  ),
            shape: WidgetStateProperty.resolveWith((states) {
              return isIconOnly
                  ? const RoundedRectangleBorder(
                      borderRadius: AppRadius.radiusS,
                    )
                  : const StadiumBorder();
            }),
            foregroundBuilder: (context, states, child) {
              final stateSpecificForegroundColor = states.contains(WidgetState.disabled)
                  ? disabledFgColor ?? context.contentDisabled
                  : effectiveForegroundColor.withValues(
                      alpha: states.contains(WidgetState.pressed) ? 0.7 : 1,
                    );

              if (loading) {
                return SizedBox(
                  width: 16.r,
                  height: 16.r,
                  child: CircularProgressLoaderUi(
                    color: stateSpecificForegroundColor,
                  ),
                );
              }

              if (isIconOnly) {
                return SvgAssetUi(
                  icon!,
                  color: iconColor ?? stateSpecificForegroundColor,
                  width: 16,
                  height: 16,
                );
              }

              final effectiveFontSize = size.textStyle.fontSize!.normalizeFontSize(context);

              return Row(
                mainAxisSize: shrinkWrap ? MainAxisSize.min : MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (leadingIcon != null) ...[
                    SvgAssetUi(
                      leadingIcon!,
                      color: applyIconColor ? iconColor ?? stateSpecificForegroundColor : null,
                      width: 16,
                      height: 16,
                    ),
                    if (hasLabel) ...[
                      const Gap(4),
                    ],
                  ],
                  Flexible(
                    child:
                        customText ??
                        TextUi(
                          text ?? '',
                          span: span,
                          overflow: size.isSmall ? TextOverflow.clip : TextOverflow.ellipsis,
                          maxLines: size.isSmall ? 1 : maxLines,
                          height: effectiveHeight / effectiveFontSize,
                          style: size.textStyle.copyWith(
                            decoration: textDecoration,
                            fontWeight: FontWeight.w600,
                            decorationColor: stateSpecificForegroundColor,
                            color: stateSpecificForegroundColor,
                          ),
                        ),
                  ),
                  if (icon != null) ...[
                    if (hasLabel) ...[
                      const Gap(4),
                    ],
                    if (iconBuilder != null) ...[
                      iconBuilder!.call(
                        SvgAssetUi(
                          icon!,
                          color: applyIconColor ? iconColor ?? stateSpecificForegroundColor : null,
                          width: 16,
                          height: 16,
                        ),
                      ),
                    ] else ...[
                      SvgAssetUi(
                        icon!,
                        color: applyIconColor ? iconColor ?? stateSpecificForegroundColor : null,
                        width: 16,
                        height: 16,
                      ),
                    ],
                  ],
                ],
              );
            },
            backgroundBuilder: type.isTertiary
                ? null
                : (context, states, child) {
                    final isDisabled = states.contains(WidgetState.disabled);
                    // use gradient for primary buttons when not disabled,
                    // not destructive and no custom background color provided
                    final shouldUseGradient = type.isPrimary && !isDisabled && backgroundColor == null;

                    final effectiveGradient = shouldUseGradient
                        ? (backgroundGradient ??
                              LinearGradient(
                                colors: context.isDarkMode
                                    ? isDestructive
                                          ? [AppColors.red400, AppColors.red700]
                                          : [AppColors.brand400, AppColors.brand700]
                                    : isDestructive
                                    ? [AppColors.red300, AppColors.red600]
                                    : [AppColors.brand300, AppColors.brand600],
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                              ))
                        : null;

                    final effectiveBackgroundColor = shouldUseGradient
                        ? null
                        : type.isPrimary
                        ? (isDisabled
                              ? disabledBgColor ?? context.backgroundDisabled
                              : isDestructive
                              ? context.backgroundNegative
                              : backgroundColor)
                        : isDisabled
                        ? disabledBgColor ?? backgroundColor
                        : backgroundColor;

                    return Container(
                      constraints: BoxConstraints(
                        minHeight: effectiveHeight,
                        minWidth: effectiveWidth,
                      ),
                      decoration: ShapeDecoration(
                        gradient: effectiveGradient,
                        shape: isIconOnly
                            ? RoundedRectangleBorder(
                                borderRadius: AppRadius.radiusM,
                                side: BorderSide(
                                  color:
                                      borderColor ??
                                      (type.isPrimary
                                          ? Colors.transparent
                                          : isDisabled
                                          ? context.borderDisabled
                                          : type.isSecondaryColor
                                          ? context.borderBrand
                                          : context.borderPrimary),
                                  width: borderColor == null && type.isPrimary ? 0 : 1.r,
                                ),
                              )
                            : StadiumBorder(
                                side: BorderSide(
                                  color:
                                      borderColor ??
                                      (type.isPrimary
                                          ? Colors.transparent
                                          : isDisabled
                                          ? context.borderDisabled
                                          : type.isSecondaryColor
                                          ? context.borderBrand
                                          : context.borderPrimary),
                                  width: borderColor == null && type.isPrimary ? 0 : 1.r,
                                ),
                              ),
                        color: effectiveBackgroundColor,
                      ),
                      child: child,
                    );
                  },
          ),
          child: const SizedBox.shrink(),
        ),
      ),
    );
  }
}

class CopyButtonUi extends StatefulWidget {
  const CopyButtonUi({
    required this.text,
    this.onCopied,
    this.backgroundColor,
    this.borderColor,
    this.foregroundColor,
    super.key,
  });

  final String text;
  final VoidCallback? onCopied;
  final Color? borderColor;
  final Color? backgroundColor;
  final Color? foregroundColor;

  @override
  State<CopyButtonUi> createState() => _CopyButtonUiState();
}

class _CopyButtonUiState extends State<CopyButtonUi> {
  bool showCopied = false;

  @override
  void setState(VoidCallback fn) {
    if (!mounted) return;
    super.setState(fn);
  }

  Future<void> copyText() async {
    showCopied = true;
    setState(() {});
    copyToClipboard(text: widget.text, showCopiedToast: false);
    widget.onCopied?.call();
    await Future<void>.delayed(AppDurations.slowest);
    showCopied = false;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return ButtonUi.secondary(
      isGrayScale: true,
      shrinkWrap: true,
      leadingIcon: !showCopied ? AppIcons.copy : null,
      icon: showCopied ? AppIcons.check : null,
      size: ButtonSize.small,
      borderColor: widget.borderColor ?? context.utilityBrand100,
      foregroundColor: widget.foregroundColor ?? context.utilityBrand800,
      backgroundColor: widget.backgroundColor ?? context.utilityBrand100,
      text: showCopied ? 'Copied' : 'Copy',
      iconColor: widget.foregroundColor ?? context.utilityBrand800,
      onPressed: copyText,
      buttonTag: 'copy_button',
    );
  }
}
