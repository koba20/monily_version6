import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart' show SizeExtension;
import 'package:rovvo/src/domain/extensions/extensions.dart';
import 'package:rovvo/src/presentation/resources/res.dart';
import 'package:rovvo/src/presentation/resources/typography.res.dart';

class TextUi extends StatelessWidget {
  const TextUi(
    this.data, {
    super.key,
    this.color,
    this.maxLines,
    this.fontWeight,
    this.fontFamily,
    this.textAlign = TextAlign.start,
    this.isSelectable = false,
    this.height,
    this.letterSpacing,
    this.overflow,
    this.span,
    this.style = AppTypography.bodyMedium,
  });

  const TextUi.rich(
    this.span, {
    super.key,
    this.color,
    this.maxLines,
    this.fontWeight,
    this.fontFamily,
    this.textAlign = TextAlign.start,
    this.isSelectable = false,
    this.height,
    this.letterSpacing,
    this.overflow,
    this.style = AppTypography.bodyMedium,
  }) : data = '';

  const TextUi.largeDisplay(
    this.data, {
    super.key,
    this.color,
    this.maxLines,
    this.fontWeight,
    this.fontFamily,
    this.textAlign = TextAlign.center,
    this.style = AppTypography.displayLarge,
    this.isSelectable = false,
    this.height,
    this.letterSpacing,
    this.overflow,
    this.span,
  });

  const TextUi.mediumDisplay(
    this.data, {
    super.key,
    this.color,
    this.maxLines,
    this.fontWeight,
    this.fontFamily,
    this.textAlign = TextAlign.center,
    this.style = AppTypography.displayMedium,
    this.isSelectable = false,
    this.height,
    this.letterSpacing,
    this.overflow,
    this.span,
  });

  const TextUi.extraLargeTitle(
    this.data, {
    super.key,
    this.color,
    this.maxLines,
    this.fontWeight,
    this.fontFamily,
    this.textAlign = TextAlign.center,
    this.style = AppTypography.displaySmall,
    this.isSelectable = false,
    this.height,
    this.letterSpacing,
    this.overflow,
    this.span,
  });

  const TextUi.largeTitle(
    this.data, {
    super.key,
    this.color,
    this.maxLines,
    this.fontWeight,
    this.fontFamily,
    this.textAlign = TextAlign.center,
    this.style = AppTypography.displaySmall,
    this.isSelectable = false,
    this.height,
    this.letterSpacing,
    this.overflow,
    this.span,
  });

  const TextUi.titleLarge(
    this.data, {
    super.key,
    this.color,
    this.maxLines,
    this.fontWeight,
    this.fontFamily,
    this.textAlign = TextAlign.start,
    this.isSelectable = false,
    this.height,
    this.letterSpacing,
    this.overflow,
    this.span,
    this.style = AppTypography.titleLarge,
  });

  const TextUi.titleMedium(
    this.data, {
    super.key,
    this.color,
    this.maxLines,
    this.fontWeight,
    this.fontFamily,
    this.textAlign = TextAlign.start,
    this.isSelectable = false,
    this.height,
    this.letterSpacing,
    this.overflow,
    this.span,
    this.style = AppTypography.titleMedium,
  });

  const TextUi.titleSmall(
    this.data, {
    super.key,
    this.color,
    this.maxLines,
    this.fontWeight,
    this.fontFamily,
    this.textAlign = TextAlign.start,
    this.isSelectable = false,
    this.height,
    this.letterSpacing,
    this.overflow,
    this.span,
    this.style = AppTypography.titleSmall,
  });

  const TextUi.bodyLarge(
    this.data, {
    super.key,
    this.color,
    this.maxLines,
    this.fontWeight,
    this.fontFamily,
    this.textAlign = TextAlign.start,
    this.isSelectable = false,
    this.height,
    this.letterSpacing,
    this.overflow,
    this.span,
    this.style = AppTypography.bodyLarge,
  });

  const TextUi.bodyMedium(
    this.data, {
    super.key,
    this.color,
    this.maxLines,
    this.fontWeight,
    this.fontFamily,
    this.textAlign = TextAlign.start,
    this.isSelectable = false,
    this.height,
    this.letterSpacing,
    this.overflow,
    this.span,
    this.style = AppTypography.bodyMedium,
  });

  const TextUi.bodySmall(
    this.data, {
    super.key,
    this.color,
    this.maxLines,
    this.fontWeight,
    this.fontFamily,
    this.textAlign = TextAlign.start,
    this.isSelectable = false,
    this.height,
    this.letterSpacing,
    this.overflow,
    this.span,
    this.style = AppTypography.bodySmall,
  });

  final String data;
  final TextStyle style;
  final Color? color;
  final int? maxLines;
  final FontWeight? fontWeight;
  final String? fontFamily;
  final TextAlign? textAlign;
  final bool isSelectable;
  final double? height;
  final double? letterSpacing;
  final TextOverflow? overflow;
  final TextSpan? span;

  @override
  Widget build(BuildContext context) {
    final textScaler = MediaQuery.of(context).textScaler;
    final effectiveLineHeight = textScaler == TextScaler.noScaling
        ? null
        : height ??
              (style.height != null && (style.fontSize ?? 0) > 0
                  ? (style.height! * style.fontSize!).r / style.fontSize!.normalizeFontSize(context)
                  : 1.3);

    final effectiveStyle = style.copyWith(
      color: color,
      letterSpacing: letterSpacing,
      fontSize: style.fontSize?.normalizeFontSize(context),
      height: effectiveLineHeight,
      fontWeight: fontWeight,
      fontFamily: fontFamily,
    );

    if (isSelectable) {
      if (span != null) {
        return SelectableText.rich(
          span!,
          textAlign: textAlign,
          textWidthBasis: TextWidthBasis.parent,
          maxLines: maxLines,
          style: effectiveStyle,
        );
      }

      return SelectableText(
        data,
        textAlign: textAlign,
        textWidthBasis: TextWidthBasis.parent,
        maxLines: maxLines,
        style: effectiveStyle,
      );
    }

    if (span != null) {
      return Text.rich(
        span!,
        textAlign: textAlign,
        textWidthBasis: TextWidthBasis.parent,
        maxLines: maxLines,
        overflow: overflow ?? TextOverflow.visible,
        softWrap: true,
        style: effectiveStyle,
      );
    }

    return Text(
      data,
      textAlign: textAlign,
      textWidthBasis: TextWidthBasis.parent,
      maxLines: maxLines,
      overflow: overflow ?? TextOverflow.visible,
      softWrap: true,
      style: effectiveStyle,
    );
  }
}

class TextSpanUi extends TextSpan {
  TextSpanUi(
    BuildContext context, {
    super.text,
    TextStyle? spanStyle,
    double? height,
    super.children,
    super.recognizer,
    super.locale,
  }) : super(
         style: spanStyle?.copyWith(
           fontSize: spanStyle.fontSize?.normalizeFontSize(context),
           height:
               height ??
               (spanStyle.height != null && (spanStyle.fontSize ?? 0) > 0
                   ? (spanStyle.height! * spanStyle.fontSize!) / spanStyle.fontSize!.normalizeFontSize(context)
                   : null),
         ),
       );
}
