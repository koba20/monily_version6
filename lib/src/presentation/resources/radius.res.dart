import 'package:flutter/material.dart';

/// Border radius values from design system.
abstract class AppRadius {
  // Radius values
  static const double xs = 4;
  static const double s = 8;
  static const double m = 12;
  static const double l = 16;
  static const double xl = 20;
  static const double xxl = 24;
  static const double xxxl = 32;
  static const double circle = 50;
  static const double pill = 999;

  // BorderRadius helpers
  static const BorderRadius radiusXs = BorderRadius.all(Radius.circular(xs));
  static const BorderRadius radiusS = BorderRadius.all(Radius.circular(s));
  static const BorderRadius radiusM = BorderRadius.all(Radius.circular(m));
  static const BorderRadius radiusL = BorderRadius.all(Radius.circular(l));
  static const BorderRadius radiusXl = BorderRadius.all(Radius.circular(xl));
  static const BorderRadius radiusXxl = BorderRadius.all(Radius.circular(xxl));
  static const BorderRadius radiusXxxl = BorderRadius.all(Radius.circular(xxxl));
  static const BorderRadius radiusCircle = BorderRadius.all(Radius.circular(circle));
  static const BorderRadius radiusPill = BorderRadius.all(Radius.circular(pill));
}

/// Border width values from design system.
abstract class AppBorderWidth {
  static const double xs = 1;
  static const double s = 1.5;
  static const double m = 2;
  static const double l = 4;
  static const double xl = 8;
}
