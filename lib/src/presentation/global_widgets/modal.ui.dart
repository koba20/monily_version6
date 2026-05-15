import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart'
    show BorderRadiusExtension, EdgeInsetsExtension, SizeExtension;
import 'package:get/get.dart';
import 'package:rovvo/src/data/enums/enums.dart';
import 'package:rovvo/src/presentation/resources/res.dart';
import 'package:rovvo/src/presentation/utility/ui_helpers.utils.dart';
import 'package:rovvo/src/presentation/widgets.dart';

class BasicModalUi extends StatelessWidget {
  const BasicModalUi({
    required this.title,
    this.titleTextStyle,
    this.titleSpan,
    this.img,
    super.key,
    this.subtitleText,
    this.subtitleWidget,
    this.onPrimaryButtonPressed,
    this.onSecondaryButtonPressed,
    this.primaryButtonText,
    this.secondaryButtonText,
    this.titleTextAlign,
    this.subtitleTextAlign,
    this.buttonSize = ButtonSize.medium,
    this.isPrimaryButtonDestructive = false,
    this.useSecondaryButton = false,
    this.usePrimaryButton = true,
    this.primaryButtonLoading = false,
    this.imgHeight = 120,
    this.contentPadding = 24,
    this.titleGap = 24,
    this.subtitleGap = 8,
    this.buttonGap = 40,
    this.secondaryButtonColor,
    this.secondaryButtonTextColor,
  }) : assert(
         !useSecondaryButton || secondaryButtonText != null,
         'If useSecondaryButton is true, provide a text for the button',
       ),
       assert(
         !usePrimaryButton || primaryButtonText != null,
         'If usePrimaryButton is true, provide a text for the button',
       );

  final String title;
  final TextStyle? titleTextStyle;
  final TextSpan? titleSpan;
  final double titleGap;
  final double subtitleGap;
  final String? img;
  final String? subtitleText;
  final TextAlign? titleTextAlign;
  final TextAlign? subtitleTextAlign;
  final Widget? subtitleWidget;
  final String? primaryButtonText;
  final String? secondaryButtonText;
  final VoidCallback? onPrimaryButtonPressed;
  final VoidCallback? onSecondaryButtonPressed;
  final bool useSecondaryButton;
  final bool usePrimaryButton;
  final bool isPrimaryButtonDestructive;
  final bool primaryButtonLoading;
  final double imgHeight;
  final double contentPadding;
  final double buttonGap;
  final ButtonSize buttonSize;
  final Color? secondaryButtonColor;
  final Color? secondaryButtonTextColor;

  @override
  Widget build(BuildContext context) {
    return ModalUi(
      contentPadding: contentPadding,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (img != null) ...[
            if (img!.endsWith('.riv')) ...[
              RiveAssetUi(
                img!,
                height: imgHeight,
              ),
            ] else if (img!.endsWith('.json')) ...[
              LottieAssetUi(
                img!,
                height: imgHeight,
              ),
            ] else if (img!.endsWith('.svg')) ...[
              SvgAssetUi(
                img!,
                height: imgHeight,
              ),
            ] else ...[
              Image.asset(
                img!,
                height: imgHeight,
              ),
            ],
            Gap(titleGap),
          ],
          TextUi(
            title,
            span: titleSpan,
            textAlign: titleTextAlign ?? TextAlign.center,
            style: (titleTextStyle ?? AppTypography.titleLarge).copyWith(
              fontWeight: FontWeight.w600,
              color: context.contentPrimary,
            ),
          ),

          if (subtitleWidget != null) ...[
            Gap(subtitleGap),
            subtitleWidget!,
          ] else if (subtitleText?.isNotEmpty ?? false) ...[
            Gap(subtitleGap),
            TextUi.bodyMedium(
              subtitleText!,
              color: context.contentSecondary,
              textAlign: subtitleTextAlign ?? TextAlign.center,
            ).paddingSymmetric(
              horizontal: subtitleTextAlign == TextAlign.start ? 0 : 4.r,
            ),
          ],
          Gap(buttonGap),
          if (useSecondaryButton) ...[
            ButtonUi.secondary(
              text: secondaryButtonText,
              isGrayScale: true,
              foregroundColor: secondaryButtonTextColor,
              size: buttonSize,
              backgroundColor: secondaryButtonColor,
              onPressed: onSecondaryButtonPressed,
            ),
            const Gap(8),
          ],
          if (usePrimaryButton) ...[
            ButtonUi.primary(
              text: primaryButtonText,
              size: buttonSize,
              isDestructive: isPrimaryButtonDestructive,
              onPressed: onPrimaryButtonPressed,
              loading: primaryButtonLoading,
            ),
          ],
        ],
      ),
    );
  }
}

class ModalUi extends StatelessWidget {
  const ModalUi({
    required this.child,
    super.key,
    this.contentPadding = 24.0,
    this.horizontalPadding = 16.0,
    this.bottomGap = 24,
    this.bgColor,
    this.applyBottomViewPadding = true,
    this.maxHeight,
    this.minHeight,
    this.enableScroll = true,
    this.dragIndicatorColor,
    this.showDragIndicator = true,
    this.borderRadius,
    this.physics,
  });

  final Widget child;
  final double contentPadding;
  final double horizontalPadding;
  final double bottomGap;
  final Color? bgColor;
  final bool applyBottomViewPadding;
  final double? maxHeight;
  final double? minHeight;
  final bool enableScroll;
  final bool showDragIndicator;
  final Color? dragIndicatorColor;
  final Radius? borderRadius;
  final ScrollPhysics? physics;

  @override
  Widget build(BuildContext context) {
    final kBottomPadding = applyBottomViewPadding ? MediaQuery.of(context).padding.bottom : 0.0;
    final keyboardHeight = enableScroll ? MediaQuery.of(context).viewInsets.bottom : 0;
    return GestureDetector(
      onTap: () => removePrimaryFocusFromUiElement(context),
      child: SafeArea(
        bottom: false,
        child: Container(
          constraints: BoxConstraints(
            maxHeight: maxHeight ?? context.height * .85,
            minHeight: minHeight ?? context.height * .25,
          ),
          margin: const EdgeInsets.symmetric(
            horizontal: 8,
          ).r.copyWith(bottom: kBottomPadding),
          padding: EdgeInsets.symmetric(
            horizontal: horizontalPadding,
          ).r,
          decoration: BoxDecoration(
            color: bgColor ?? context.surfaceL1,
            borderRadius: BorderRadius.all(
              borderRadius ?? const Radius.circular(AppRadius.xxl),
            ).r,
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.vertical(
              top: borderRadius ?? const Radius.circular(AppRadius.xxl),
              bottom: borderRadius ?? const Radius.circular(AppRadius.xxl),
            ).r,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                if (showDragIndicator) ...[
                  Center(
                    child: ModalDragIndicatorUi(
                      color: dragIndicatorColor,
                    ),
                  ),
                ],
                Gap(contentPadding),
                Flexible(
                  child: enableScroll
                      ? SingleChildScrollView(
                          physics:
                              physics ??
                              const BouncingScrollPhysics(
                                parent: ClampingScrollPhysics(),
                              ),
                          reverse: true,
                          child: child,
                        )
                      : child,
                ),
                Gap(bottomGap + keyboardHeight),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
