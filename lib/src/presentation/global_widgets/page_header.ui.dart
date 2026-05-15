import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart' show SizeExtension;
import 'package:rovvo/src/presentation/resources/res.dart';
import 'package:rovvo/src/presentation/widgets.dart';

class PageHeaderUi extends StatelessWidget {
  const PageHeaderUi({
    required this.title,
    this.subtitle,
    this.subtitleWidget,
    this.titleSpan,
    this.titleColor,
    this.subtitleColor,
    this.titleStyle,
    this.subtitleStyle = AppTypography.bodyMedium,
    this.subtitleHeight,
    this.crossAxisAlignment = CrossAxisAlignment.stretch,
    this.textAlign,
    this.animateTexts = true,
    super.key,
  }) : assert(
         subtitle == null || subtitleWidget == null,
         'Cannot provide both subtitle and subtitleWidget. Please choose one.',
       ),
       assert(
         title.length > 0 || titleSpan != null,
         'Must provide either a non-empty title or a titleSpan. Both cannot be empty.',
       );

  final String title;
  final String? subtitle;
  final Widget? subtitleWidget;
  final TextStyle? titleStyle;
  final TextStyle subtitleStyle;
  final double? subtitleHeight;
  final TextSpan? titleSpan;
  final Color? titleColor;
  final Color? subtitleColor;
  final CrossAxisAlignment crossAxisAlignment;
  final TextAlign? textAlign;
  final bool animateTexts;

  @override
  Widget build(BuildContext context) {
    final effectiveTextAlign =
        textAlign ?? (crossAxisAlignment == CrossAxisAlignment.center ? TextAlign.center : TextAlign.start);
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: crossAxisAlignment,
      children: [
        AppFadeInUp(
          key: const Key('page_header_title'),
          animate: animateTexts,
          child: TextUi(
            title,
            span: titleSpan,
            textAlign: effectiveTextAlign,
            height: 1,
            style: (titleStyle ?? AppTypography.headlineMedium).copyWith(
              color: titleColor ?? context.contentPrimary,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        if (subtitleWidget != null) ...[
          const Gap(4),
          AppFadeInUp(
            key: const Key('page_header_subtitle_widget'),
            delay: AppDurations.xFast,
            animate: animateTexts,
            child: subtitleWidget!,
          ),
        ] else if (subtitle?.isNotEmpty ?? false) ...[
          const Gap(4),
          AppFadeInUp(
            key: const Key('page_header_subtitle'),
            delay: AppDurations.xFast,
            animate: animateTexts,
            child: TextUi(
              subtitle!,
              textAlign: effectiveTextAlign,
              height: subtitleHeight ?? 16.r / 14,
              fontWeight: FontWeight.w500,
              style: subtitleStyle.copyWith(
                color: subtitleColor ?? context.contentTertiary,
              ),
            ),
          ),
        ],
      ],
    );
  }
}
