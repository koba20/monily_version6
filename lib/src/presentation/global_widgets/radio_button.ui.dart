import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart'
    show BorderRadiusExtension, BoxConstraintsExtension, EdgeInsetsExtension, SizeExtension;
import 'package:rovvo/src/domain/extensions/extensions.dart';
import 'package:rovvo/src/presentation/resources/res.dart';
import 'package:rovvo/src/presentation/widgets.dart';

enum RadioLocation {
  leading,
  trailing
  ;

  bool get isLeading => this == leading;
}

class RadioButtonUi extends StatelessWidget {
  const RadioButtonUi({
    this.title = '',
    this.subtitle = '',
    this.leading,
    this.imgUrl,
    this.padding,
    this.maxLines = 2,
    this.showBorder = true,
    this.isSelected = false,
    this.hasBackgroundColor = true,
    this.capitalizeValue = false,
    this.isDisabled = false,
    this.radioLocation = RadioLocation.trailing,
    this.titleSpacing,
    this.networkImagePlaceholder,
    this.subtitleColor,
    super.key,
    this.onTap,
  });

  const RadioButtonUi.simple({
    required String value,
    super.key,
    this.leading,
    this.onTap,
    this.imgUrl,
    this.maxLines = 2,
    this.showBorder = true,
    this.isSelected = false,
    this.hasBackgroundColor = true,
    this.capitalizeValue = false,
    this.isDisabled = false,
    this.padding,
    this.networkImagePlaceholder,
    this.titleSpacing,
    this.subtitleColor,
    this.radioLocation = RadioLocation.trailing,
  }) : title = '',
       subtitle = value;

  final bool isSelected;
  final String title;
  final double? titleSpacing;
  final String subtitle;
  final bool showBorder;
  final bool hasBackgroundColor;
  final Widget? leading;
  final String? imgUrl;
  final int maxLines;
  final bool capitalizeValue;
  final RadioLocation radioLocation;
  final bool isDisabled;
  final Color? subtitleColor;
  final VoidCallback? onTap;
  final EdgeInsets? padding;
  final Widget? networkImagePlaceholder;

  @override
  Widget build(BuildContext context) {
    final effectivePadding = EdgeInsets.symmetric(
      vertical: 8,
      horizontal: title.isNotEmpty ? 0 : 12,
    ).r;

    return InkWell(
      borderRadius: AppRadius.radiusL.r,
      onTap: isDisabled ? null : onTap,
      child: Container(
        padding: padding ?? effectivePadding,
        constraints: const BoxConstraints(minHeight: 48).r,
        decoration: BoxDecoration(
          borderRadius: AppRadius.radiusL.r,
          border: showBorder && hasBackgroundColor
              ? Border.all(
                  width: 1.r,
                  color: isSelected ? context.borderBrand : context.borderDisabled,
                )
              : null,
          color: hasBackgroundColor ? context.utilityGray100.withValues(alpha: 0.3) : null,
        ),
        child: Row(
          crossAxisAlignment: leading != null && title.isNotEmpty
              ? CrossAxisAlignment.start
              : CrossAxisAlignment.center,
          children: [
            if (leading != null) ...[
              leading!,
            ] else if (imgUrl != null || networkImagePlaceholder != null) ...[
              NetworkImageUi(
                imageUrl: imgUrl ?? '',
                baseWidget: networkImagePlaceholder,
                height: 32,
                width: 32,
              ),
              const Gap(8),
            ] else if (radioLocation.isLeading) ...[
              RadioUi(
                isSelected: isSelected,
              ),
            ],
            if (radioLocation.isLeading || leading != null) ...[
              Gap(titleSpacing ?? (title.isNotEmpty ? 16 : 8)),
            ],
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (title.isNotEmpty) ...[
                    TextUi.bodyLarge(
                      capitalizeValue ? title.trimExtraSpace.capitalize : title.trimExtraSpace,
                      maxLines: maxLines,
                      color: isDisabled ? context.contentDisabled : context.contentPrimary,
                    ),
                  ],
                  TextUi.bodyMedium(
                    capitalizeValue ? subtitle.trimExtraSpace.capitalize : subtitle.trimExtraSpace,
                    maxLines: maxLines,
                    fontWeight: title.isNotEmpty ? FontWeight.normal : FontWeight.w500,
                    height: 16.r / (AppTypography.bodyMedium.fontSize ?? 14).normalizeFontSize(context),
                    color: isDisabled
                        ? context.contentDisabled
                        : subtitleColor ?? (title.isEmpty ? context.contentSecondary : context.contentTertiary),
                  ),
                ],
              ),
            ),
            if (!radioLocation.isLeading) ...[
              const Gap(8),
              RadioUi(
                isSelected: isSelected,
              ),
              if (leading == null && title.isEmpty) ...[
                const Gap(4),
              ] else ...[
                const Gap(2),
              ],
            ],
          ],
        ),
      ),
    );
  }
}

class RadioUi extends StatelessWidget {
  const RadioUi({
    this.isSelected = false,
    this.size = 16,
    super.key,
  });

  final bool isSelected;
  final double size;

  @override
  Widget build(BuildContext context) {
    return RadioGroup(
      groupValue: true,
      onChanged: (value) {},
      child: SizedBox(
        height: size.r,
        width: size.r,
        child: Radio(
          value: isSelected,
          materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
          fillColor: WidgetStateProperty.resolveWith<Color>((states) {
            if (!states.contains(WidgetState.selected)) {
              return context.borderPrimary; // Disabled color
            }
            return context.borderBrand; // Enabled color
          }),
        ),
      ),
    );
  }
}
