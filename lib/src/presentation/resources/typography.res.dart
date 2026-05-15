import 'package:flutter/material.dart';
import 'package:rovvo/src/presentation/resources/colors.res.dart';

/// App typography styles.
abstract class AppTypography {
  // Display
  static const TextStyle displayLarge = TextStyle(
    fontFamily: 'Pais',
    fontSize: 57,
    fontWeight: FontWeight.w400,
    letterSpacing: -0.25,
    height: 1.12,
  );

  static const TextStyle displayMedium = TextStyle(
    fontFamily: 'Pais',
    fontSize: 45,
    fontWeight: FontWeight.w400,
    letterSpacing: 0,
    height: 1.16,
  );

  static const TextStyle displaySmall = TextStyle(
    fontFamily: 'Pais',
    fontSize: 36,
    fontWeight: FontWeight.w400,
    letterSpacing: 0,
    height: 44 / 36,
  );

  // Headline
  static const TextStyle headlineLarge = TextStyle(
    fontFamily: 'Pais',
    fontSize: 32,
    fontWeight: FontWeight.w600,
    letterSpacing: 0,
    height: 40 / 32,
  );

  static const TextStyle headlineMedium = TextStyle(
    fontFamily: 'Pais',
    fontSize: 28,
    fontWeight: FontWeight.w600,
    letterSpacing: 0,
    height: 36 / 28,
  );

  static const TextStyle headlineSmall = TextStyle(
    fontFamily: 'Pais',
    fontSize: 24,
    fontWeight: FontWeight.w600,
    letterSpacing: 0,
    height: 32 / 24,
  );

  // Title
  static const TextStyle titleLarge = TextStyle(
    fontFamily: 'Pais',
    fontSize: 22,
    fontWeight: FontWeight.w600,
    letterSpacing: 0,
    height: 28 / 22,
  );

  static const TextStyle titleMedium = TextStyle(
    fontFamily: 'Pais',
    fontSize: 16,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.15,
    height: 24 / 16,
  );

  static const TextStyle titleSmall = TextStyle(
    fontFamily: 'Pais',
    fontSize: 14,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.1,
    height: 20 / 14,
  );

  // Body
  static const TextStyle bodyLarge = TextStyle(
    fontFamily: 'Pais',
    fontSize: 16,
    fontWeight: FontWeight.w400,
    letterSpacing: 0,
    height: 24 / 16,
  );

  static const TextStyle bodyMedium = TextStyle(
    fontFamily: 'Pais',
    fontSize: 14,
    fontWeight: FontWeight.w400,
    letterSpacing: 0,
    height: 20 / 14,
  );

  static const TextStyle bodySmall = TextStyle(
    fontFamily: 'Pais',
    fontSize: 12,
    fontWeight: FontWeight.w400,
    letterSpacing: 0,
    height: 16 / 12,
  );

  // Label
  static const TextStyle labelLarge = TextStyle(
    fontFamily: 'Pais',
    fontSize: 16,
    fontWeight: FontWeight.w600,
    letterSpacing: 0,
    height: 24 / 16,
  );

  static const TextStyle labelMedium = TextStyle(
    fontFamily: 'Pais',
    fontSize: 14,
    fontWeight: FontWeight.w600,
    letterSpacing: 0,
    height: 20 / 14,
  );

  static const TextStyle labelSmall = TextStyle(
    fontFamily: 'Pais',
    fontSize: 14,
    fontWeight: FontWeight.w600,
    letterSpacing: 0,
    height: 20 / 14,
  );

  /// Get text theme for light mode.
  static TextTheme get lightTextTheme => const TextTheme(
    displayLarge: displayLarge,
    displayMedium: displayMedium,
    displaySmall: displaySmall,
    headlineLarge: headlineLarge,
    headlineMedium: headlineMedium,
    headlineSmall: headlineSmall,
    titleLarge: titleLarge,
    titleMedium: titleMedium,
    titleSmall: titleSmall,
    bodyLarge: bodyLarge,
    bodyMedium: bodyMedium,
    bodySmall: bodySmall,
    labelLarge: labelLarge,
    labelMedium: labelMedium,
    labelSmall: labelSmall,
  ).apply(bodyColor: AppColors.neutral900, displayColor: AppColors.neutral900);

  /// Get text theme for dark mode.
  static TextTheme get darkTextTheme => const TextTheme(
    displayLarge: displayLarge,
    displayMedium: displayMedium,
    displaySmall: displaySmall,
    headlineLarge: headlineLarge,
    headlineMedium: headlineMedium,
    headlineSmall: headlineSmall,
    titleLarge: titleLarge,
    titleMedium: titleMedium,
    titleSmall: titleSmall,
    bodyLarge: bodyLarge,
    bodyMedium: bodyMedium,
    bodySmall: bodySmall,
    labelLarge: labelLarge,
    labelMedium: labelMedium,
    labelSmall: labelSmall,
  ).apply(bodyColor: AppColors.white, displayColor: AppColors.white);
}
