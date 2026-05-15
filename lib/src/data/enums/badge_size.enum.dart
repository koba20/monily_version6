import 'package:flutter/rendering.dart';
import 'package:rovvo/src/presentation/resources/res.dart';

enum BadgeSize {
  small(24, 12, AppTypography.bodySmall),
  medium(28, 12, AppTypography.bodyMedium),
  large(32, 16, AppTypography.bodyLarge)
  ;

  const BadgeSize(
    this.height,
    this.iconSize,
    this.textStyle,
  );
  final double height;
  final double iconSize;
  final TextStyle textStyle;
}

extension BadgeSizeX on BadgeSize {
  bool get isSmall => this == BadgeSize.small;
  bool get isMedium => this == BadgeSize.medium;
  bool get isLarge => this == BadgeSize.large;
}
