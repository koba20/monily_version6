import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart'
    show BorderRadiusExtension, EdgeInsetsExtension, SizeExtension;
import 'package:get/get.dart';
import 'package:rovvo/src/domain/extensions/extensions.dart';
import 'package:rovvo/src/presentation/resources/res.dart';
import 'package:rovvo/src/presentation/utility/animations/button_pressed_animation.util.dart';
import 'package:rovvo/src/presentation/widgets.dart';

class TextFieldPlaceholderUi extends StatelessWidget {
  const TextFieldPlaceholderUi({
    this.labelText,
    this.onTap,
    this.value,
    this.valueWidget,
    this.helperText,
    this.helperWidget,
    this.errorText,
    this.enabled = true,
    this.isRequired = false,
    this.hasError = false,
    this.showClearButton = false,
    this.showHintState = false,
    this.onClear,
    super.key,
    this.prefixImg,
    this.prefixWidget,
    this.suffixImg,
    this.suffixWidget,
  });

  final bool enabled;
  final String? errorText;
  final bool hasError;
  final String? helperText;
  final Widget? helperWidget;
  final bool isRequired;
  final String? labelText;
  final VoidCallback? onClear;
  final VoidCallback? onTap;
  final String? prefixImg;
  final Widget? prefixWidget;
  final bool showClearButton;
  final bool showHintState;
  final String? suffixImg;
  final Widget? suffixWidget;
  final String? value;
  final Widget? valueWidget;

  @override
  Widget build(BuildContext context) {
    final showHelperWidget = helperWidget != null && !hasError;
    final hasLogo = prefixImg?.isNotEmpty ?? false;
    final isSvgLogo = prefixImg?.endsWith('.svg') ?? false;
    final fetchLogoFromNetwork = prefixImg?.isURL ?? false;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (labelText?.isNotEmpty ?? false) ...[
          TextFieldLabelUi(
            labelText: labelText,
            isRequired: isRequired,
            enabled: enabled,
          ),
          const Gap(8),
        ],
        ButtonPressAnimation.noShrink(
          onTap: onTap,
          child: Container(
            height: 48.r,
            padding: const EdgeInsets.symmetric(horizontal: 12).r,
            decoration: BoxDecoration(
              color: enabled ? context.surfaceL1 : context.backgroundDisabled,
              borderRadius: AppRadius.radiusM.r,
              border: Border.all(
                width: hasError ? 1.r : 0.5.r,
                color: enabled
                    ? hasError
                          ? context.borderNegative
                          : context.borderTertiary
                    : context.borderDisabled,
              ),
            ),
            child: Row(
              children: [
                if (prefixWidget != null) ...[
                  prefixWidget!,
                  const Gap(8),
                ] else if (hasLogo) ...[
                  if (fetchLogoFromNetwork) ...[
                    NetworkImageUi(
                      imageUrl: prefixImg,
                      width: 16,
                      height: 16,
                    ),
                  ] else if (isSvgLogo) ...[
                    SvgAssetUi(
                      prefixImg ?? '',
                      width: 16,
                      height: 16,
                    ),
                  ] else ...[
                    Image.asset(
                      prefixImg ?? '',
                      width: 16,
                      height: 16,
                    ),
                  ],
                  const Gap(8),
                ],
                Expanded(
                  child:
                      valueWidget ??
                      TextUi.bodyMedium(
                        value ?? '',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        fontWeight: enabled && !showHintState && value.isNotNullOrEmpty
                            ? FontWeight.w500
                            : FontWeight.normal,
                        color: enabled
                            ? showHintState || value.isNullOrEmpty
                                  ? context.contentTertiary
                                  : context.contentPrimary
                            : context.contentDisabled,
                      ),
                ),
                if (enabled && showClearButton) ...[
                  GestureDetector(
                    onTap: onClear,
                    child: SvgAssetUi(
                      AppIcons.closeCircleIcon,
                      height: 20,
                      width: 20,
                      color: context.contentPrimary,
                    ),
                  ),
                  const Gap(16),
                ],
                SizedBox(
                  width: suffixWidget == null ? 20.r : null,
                  height: suffixWidget == null ? 20.r : null,
                  child:
                      suffixWidget ??
                      SvgAssetUi(
                        suffixImg ?? AppIcons.downArrow,
                        width: 20,
                        height: 20,
                        color: enabled ? context.contentPrimary : context.contentDisabled,
                      ),
                ),
              ],
            ),
          ),
        ),
        if (showHelperWidget) ...[
          const Gap(4),
          ?helperWidget,
        ] else ...[
          if (hasError && errorText.isNotNullOrEmpty) ...[
            const Gap(4),
            TextUi.bodySmall(
              errorText!,
              color: context.contentNegative,
            ),
          ] else if (helperText.isNotNullOrEmpty) ...[
            const Gap(4),
            TextUi.bodySmall(
              helperText!,
              color: context.contentPrimary,
            ),
          ],
        ],
      ],
    );
  }
}
