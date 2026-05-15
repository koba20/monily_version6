import 'package:flutter/rendering.dart';
import 'package:rovvo/src/presentation/resources/res.dart';

enum ButtonSize {
  small(32, AppTypography.labelSmall, 12, 6),
  medium(40, AppTypography.labelMedium, 10, 16),
  large(48, AppTypography.labelLarge, 24, 16)
  ;

  const ButtonSize(
    this.height,
    this.textStyle,
    this.horizontalPadding,
    this.verticalPadding,
  );
  final double height;
  final TextStyle textStyle;
  final double horizontalPadding;
  final double verticalPadding;
}

extension ButtonSizeX on ButtonSize {
  bool get isSmall => this == ButtonSize.small;
  bool get isMedium => this == ButtonSize.medium;
  bool get isLarge => this == ButtonSize.large;
}
