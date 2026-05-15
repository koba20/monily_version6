import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show SystemUiOverlayStyle;
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Common padding and spacing values.
abstract class AppStyles {
  // Spacing values
  static const double spacing2 = 2;
  static const double spacing4 = 4;
  static const double spacing8 = 8;
  static const double spacing12 = 12;
  static const double spacing16 = 16;
  static const double spacing20 = 20;
  static const double spacing24 = 24;
  static const double spacing32 = 32;
  static const double spacing40 = 40;
  static const double spacing48 = 48;
  static const double spacing56 = 56;
  static const double spacing64 = 64;

  // Page padding
  static const EdgeInsets pagePadding = EdgeInsets.symmetric(horizontal: 16);
  static const EdgeInsets pagePaddingWithTop = EdgeInsets.fromLTRB(16, 16, 16, 0);
  static const EdgeInsets pagePaddingAll = EdgeInsets.all(16);

  // Card padding
  static const EdgeInsets cardPadding = EdgeInsets.all(16);
  static const EdgeInsets cardPaddingSmall = EdgeInsets.all(12);

  // List item padding
  static const EdgeInsets listItemPadding = EdgeInsets.symmetric(horizontal: 16, vertical: 12);

  // Button padding
  static const EdgeInsets buttonPadding = EdgeInsets.symmetric(horizontal: 24, vertical: 16);
  static const EdgeInsets buttonPaddingSmall = EdgeInsets.symmetric(horizontal: 16, vertical: 12);

  // System UI overlay styles
  static const lightSystemUIOverlayStyle = SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    systemNavigationBarColor: Colors.transparent,
    statusBarBrightness: Brightness.dark,
    statusBarIconBrightness: Brightness.light,
    systemNavigationBarIconBrightness: Brightness.light,
  );

  static const darkSystemUIOverlayStyle = SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    systemNavigationBarColor: Colors.transparent,
    statusBarBrightness: Brightness.light,
    statusBarIconBrightness: Brightness.dark,
    systemNavigationBarIconBrightness: Brightness.dark,
  );

  static OutlineInputBorder inputBorder(
    Color color, {
    double width = 0.5,
    Radius radius = const Radius.circular(12),
  }) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.all(
        radius,
      ).r,
      borderSide: BorderSide(
        color: color,
        width: width,
      ),
    );
  }
}
