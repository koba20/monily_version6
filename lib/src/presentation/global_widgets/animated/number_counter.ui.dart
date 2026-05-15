import 'dart:math' as math;
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart' show SizeExtension;
import 'package:intl/intl.dart' hide TextDirection;
import 'package:rovvo/src/domain/extensions/extensions.dart';
import 'package:rovvo/src/presentation/global_widgets/text.ui.dart';
import 'package:rovvo/src/presentation/resources/res.dart';

class NumberCounterTextUi extends ImplicitlyAnimatedWidget {
  const NumberCounterTextUi({
    required this.value,
    super.curve = Curves.easeOut,
    super.duration = const Duration(milliseconds: 1000),
    super.key,
    this.decimals = 2,
    this.currency,
    this.integerMinFontSize = 20,
    this.integerMaxFontSize = 36,
    this.decimalFontSize = 20,
    this.style,
    this.decimalStyle,
    this.showIntegerPart = true,
    this.showDecimalPart = true,
    this.showCurrency = true,
    this.useCurrencySymbol = true,
    this.alignment = Alignment.center,
  });

  final double value;
  final int decimals;
  final String? currency;
  final double integerMinFontSize;
  final double integerMaxFontSize;
  final double decimalFontSize;
  final TextStyle? style;
  final TextStyle? decimalStyle;
  final bool showIntegerPart;
  final bool showDecimalPart;
  final bool showCurrency;
  final bool useCurrencySymbol;
  final AlignmentGeometry alignment;

  @override
  ImplicitlyAnimatedWidgetState<NumberCounterTextUi> createState() => _NumberCounterTextUiState();
}

class _NumberCounterTextUiState extends AnimatedWidgetBaseState<NumberCounterTextUi> {
  late Tween<double> _counterTween;

  // Cached font sizes
  double _prevTargetIntegerFontSize = 0;
  double _targetIntegerFontSize = 0;
  String _lastTargetIntegerText = '';
  double _lastAvailableWidth = 0;
  bool _needsFontInterpolation = false;

  // Reusable TextPainter to avoid allocations
  final TextPainter _textPainter = TextPainter(
    textDirection: TextDirection.ltr,
    maxLines: 1,
  );

  // Cache for measured widths: key = "text|fontSize" -> width
  final Map<String, double> _widthCache = {};
  static const int _maxCacheSize = 50;

  // Cached NumberFormat
  static final NumberFormat _numberFormat = NumberFormat('###,###,###,###,##0');

  @override
  void initState() {
    _counterTween = Tween<double>(begin: widget.value, end: widget.value);
    super.initState();
    _prevTargetIntegerFontSize = widget.integerMaxFontSize;
    _targetIntegerFontSize = widget.integerMaxFontSize;
  }

  @override
  void didUpdateWidget(NumberCounterTextUi oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Reset caches when relevant properties change
    if (oldWidget.value != widget.value ||
        oldWidget.currency != widget.currency ||
        oldWidget.decimals != widget.decimals ||
        oldWidget.integerMaxFontSize != widget.integerMaxFontSize ||
        oldWidget.integerMinFontSize != widget.integerMinFontSize) {
      _lastTargetIntegerText = '';
      _lastAvailableWidth = 0;
      _widthCache.clear();
    }
  }

  @override
  void dispose() {
    _textPainter.dispose();
    _widthCache.clear();
    super.dispose();
  }

  @override
  void forEachTween(TweenVisitor<dynamic> visitor) {
    _counterTween =
        visitor(
              _counterTween,
              widget.value,
              (dynamic v) => Tween<double>(begin: v as double),
            )!
            as Tween<double>;
  }

  String _formatInteger(double value) {
    if (value.isNaN || value.isInfinite) {
      return '';
    }
    final truncated = (value * 100).floor() / 100;
    return _numberFormat.format(truncated);
  }

  // Optimized: reuses TextPainter and caches results
  double _measureTextWidth(String text, TextStyle style) {
    final cacheKey = '$text|${style.fontSize}|${style.fontWeight}';
    final cached = _widthCache[cacheKey];
    if (cached != null) return cached;

    _textPainter.text = TextSpan(text: text, style: style);
    _textPainter.layout();
    final width = _textPainter.width;

    // Limit cache size
    if (_widthCache.length >= _maxCacheSize) {
      _widthCache.clear();
    }
    _widthCache[cacheKey] = width;

    return width;
  }

  // Optimized: fewer iterations, early exit
  double _findBestIntegerFontSize({
    required String integerText,
    required TextStyle integerBaseStyle,
    required double minSize,
    required double maxSize,
    required double availableWidth,
    required String decimalText,
    required TextStyle decimalStyle,
    required String currencyText,
  }) {
    // Pre-compute decimal width (doesn't change with font size)
    final decWidth = _measureTextWidth(decimalText, decimalStyle);

    var low = minSize;
    var high = maxSize;

    // Reduced iterations, 1px precision is enough
    for (var i = 0; i < 8; ++i) {
      final mid = (low + high) / 2;
      final intStyle = integerBaseStyle.copyWith(fontSize: mid);
      final currencyWidth = currencyText.isNotEmpty ? _measureTextWidth(currencyText, intStyle) : 0.0;
      final intWidth = _measureTextWidth(integerText, intStyle);

      if (currencyWidth + intWidth + decWidth > availableWidth) {
        high = mid;
      } else {
        low = mid;
      }

      // Early exit if converged
      if ((high - low) < 1.0) break;
    }

    return low.clamp(minSize, maxSize);
  }

  @override
  Widget build(BuildContext context) {
    final animatedValue = _counterTween.evaluate(animation);

    final integerPart = animatedValue.truncate();
    final formattedInteger = _formatInteger(integerPart.toDouble());

    final decimalInt = ((animatedValue.remainder(1)) * math.pow(10, widget.decimals)).round();
    final decimalStr = decimalInt.toString().padLeft(widget.decimals, '0');

    final baseIntegerStyle =
        widget.style ??
        AppTypography.titleLarge.copyWith(
          color: context.contentPrimary,
          height: 1,
        );
    final baseDecimalStyle =
        widget.decimalStyle ??
        AppTypography.titleMedium.copyWith(
          color: context.contentTertiary,
          height: 1,
        );

    final currencyText = widget.showCurrency
        ? (widget.useCurrencySymbol ? widget.currency?.getCurrencySymbol ?? '' : widget.currency ?? '')
        : '';
    final decimalText = widget.showDecimalPart ? '.$decimalStr' : '';
    final decimalStyleWithSize = baseDecimalStyle.copyWith(fontSize: widget.decimalFontSize);

    return SizedBox(
      height: widget.integerMaxFontSize.r,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final availableWidth = constraints.maxWidth.isFinite && constraints.maxWidth > 0
              ? constraints.maxWidth
              : double.infinity;

          // Get the TARGET value for font size calculation
          final targetIntegerPart = widget.value.truncate();
          final targetFormattedInteger = _formatInteger(targetIntegerPart.toDouble());

          const epsilon = 0.5;
          final targetTextChanged = targetFormattedInteger != _lastTargetIntegerText;
          final widthChanged = (availableWidth - _lastAvailableWidth).abs() > epsilon;

          // Only recalculate target font size when target or width changes
          if (targetTextChanged || widthChanged) {
            _lastTargetIntegerText = targetFormattedInteger;
            _lastAvailableWidth = availableWidth;

            if (availableWidth.isFinite) {
              final testStyle = baseIntegerStyle.copyWith(fontSize: widget.integerMaxFontSize);
              final decWidth = _measureTextWidth(decimalText, decimalStyleWithSize);
              final currencyWidth = currencyText.isNotEmpty ? _measureTextWidth(currencyText, testStyle) : 0.0;
              final intWidth = _measureTextWidth(targetFormattedInteger, testStyle);

              if (currencyWidth + intWidth + decWidth <= availableWidth) {
                _needsFontInterpolation = false;
                _prevTargetIntegerFontSize = widget.integerMaxFontSize;
                _targetIntegerFontSize = widget.integerMaxFontSize;
              } else {
                final currentVisualFontSize =
                    lerpDouble(_prevTargetIntegerFontSize, _targetIntegerFontSize, animation.value) ??
                    _targetIntegerFontSize;

                _prevTargetIntegerFontSize = currentVisualFontSize;
                _targetIntegerFontSize = _findBestIntegerFontSize(
                  integerText: targetFormattedInteger,
                  integerBaseStyle: baseIntegerStyle,
                  minSize: widget.integerMinFontSize,
                  maxSize: widget.integerMaxFontSize,
                  availableWidth: availableWidth,
                  decimalText: decimalText,
                  decimalStyle: decimalStyleWithSize,
                  currencyText: currencyText,
                );
                _needsFontInterpolation = true;
              }
            } else {
              _needsFontInterpolation = false;
              _prevTargetIntegerFontSize = widget.integerMaxFontSize;
              _targetIntegerFontSize = widget.integerMaxFontSize;
            }
          }

          // Calculate final font size
          double finalFontSize;
          if (_needsFontInterpolation) {
            finalFontSize =
                lerpDouble(_prevTargetIntegerFontSize, _targetIntegerFontSize, animation.value) ??
                _targetIntegerFontSize;

            // Only clamp if current text is longer than target (e.g., 999 -> 1000 transition)
            if (availableWidth.isFinite && formattedInteger.length > targetFormattedInteger.length) {
              final maxFittingSize = _findBestIntegerFontSize(
                integerText: formattedInteger,
                integerBaseStyle: baseIntegerStyle,
                minSize: widget.integerMinFontSize,
                maxSize: finalFontSize,
                availableWidth: availableWidth,
                decimalText: decimalText,
                decimalStyle: decimalStyleWithSize,
                currencyText: currencyText,
              );
              finalFontSize = finalFontSize.clamp(widget.integerMinFontSize, maxFittingSize);
            }
          } else {
            finalFontSize = widget.integerMaxFontSize;
          }

          final integerStyle = baseIntegerStyle.copyWith(fontSize: finalFontSize);

          return TextUi.rich(
            TextSpanUi(
              context,
              children: [
                if (widget.showCurrency && currencyText.isNotEmpty)
                  TextSpanUi(context, text: currencyText, spanStyle: integerStyle),
                if (widget.showIntegerPart) TextSpanUi(context, text: formattedInteger, spanStyle: integerStyle),
                if (widget.showDecimalPart && decimalText.isNotEmpty)
                  TextSpanUi(context, text: decimalText, spanStyle: decimalStyleWithSize),
              ],
            ),
          );
        },
      ),
    );
  }
}
