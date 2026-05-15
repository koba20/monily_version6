import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart' show EdgeInsetsExtension;
import 'package:rovvo/src/presentation/resources/res.dart';
import 'package:rovvo/src/presentation/utility/ui_helpers.utils.dart';
import 'package:rovvo/src/presentation/widgets.dart';

class RovvoOutcomePageUi extends StatelessWidget {
  const RovvoOutcomePageUi({
    required this.title,
    required this.image,
    required this.description,
    this.descriptionSpan,
    this.onPrimaryButtonTapped,
    this.primaryButtonText,
    this.secondaryButtonText,
    this.onSecondaryButtonTapped,
    this.backgroundColor,
    this.showPrimaryButton = true,
    this.showSecondaryButton = false,
    this.extraBottomWidgets = const [],
    this.customOutcomeUi,
    this.usePrimaryButtonCallbackForCloseButton = true,
    this.descriptionStyle,
    this.imgHeight = 160,
    super.key,
  });

  final String title;
  final String description;
  final TextSpan? descriptionSpan;
  final String image;
  final String? primaryButtonText;
  final String? secondaryButtonText;
  final Color? backgroundColor;
  final VoidCallback? onPrimaryButtonTapped;
  final VoidCallback? onSecondaryButtonTapped;
  final bool showPrimaryButton;
  final bool showSecondaryButton;
  final List<Widget> extraBottomWidgets;
  final bool usePrimaryButtonCallbackForCloseButton;
  final Widget? customOutcomeUi;
  final TextStyle? descriptionStyle;
  final double imgHeight;

  @override
  Widget build(BuildContext context) {
    final isSvgImage = image.toLowerCase().endsWith('.svg');
    return GestureDetector(
      onTap: () => removePrimaryFocusFromUiElement(context),
      child: Scaffold(
        backgroundColor: backgroundColor,
        appBar: const EmptyAppBarUi(
          // systemOverlayStyle: lightSystemUIOverlayStyle,
        ),
        body: SafeArea(
          child: Padding(
            padding: AppStyles.pagePadding.r,
            child: CustomScrollView(
              physics: const ClampingScrollPhysics(
                parent: BouncingScrollPhysics(),
              ),
              slivers: [
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: Column(
                    children: [
                      const Spacer(flex: 2),
                      if (customOutcomeUi != null) ...[
                        customOutcomeUi!,
                      ] else ...[
                        if (isSvgImage) ...[
                          SvgAssetUi(
                            image,
                            height: imgHeight,
                          ),
                        ] else ...[
                          Image.asset(
                            image,
                            height: imgHeight,
                            cacheHeight: imgHeight.toInt(),
                            gaplessPlayback: true,
                          ),
                        ],
                        const Gap(24),
                        TextUi(
                          title,
                          fontWeight: FontWeight.w600,
                          color: context.contentPrimary,
                          textAlign: TextAlign.center,
                          letterSpacing: 0,
                          style: AppTypography.headlineMedium,
                        ),
                        const Gap(4),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4).r,
                          child: TextUi(
                            description,
                            span: descriptionSpan,
                            color: context.contentPrimary,
                            textAlign: TextAlign.center,
                            style: descriptionStyle ?? AppTypography.bodyLarge,
                          ),
                        ),
                      ],
                      const Gap(24),
                      if (extraBottomWidgets.isNotEmpty)
                        ...extraBottomWidgets
                      else ...[
                        const Spacer(flex: 3),
                      ],
                      if (showPrimaryButton) ...[
                        ButtonUi.primary(
                          text: primaryButtonText ?? 'Done',
                          onPressed: onPrimaryButtonTapped,
                        ),
                        const BottomGap(16),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
