import 'package:flutter/material.dart';
import 'package:rovvo/src/presentation/resources/res.dart';

/// Light theme configuration.
final lightAppTheme = AppTheme.light();

/// Light theme data.
final ThemeData lightThemeData = ThemeData(
  useMaterial3: true,
  brightness: Brightness.light,
  extensions: [lightAppTheme],
  colorScheme: ColorScheme.light(
    primary: lightAppTheme.backgroundBrand,
    secondary: AppColors.brand400,
    surface: lightAppTheme.surfaceL1,
    onSurface: lightAppTheme.contentPrimary,
    error: lightAppTheme.contentNegative,
    onError: lightAppTheme.contentPrimaryInverse,
  ),
  scaffoldBackgroundColor: lightAppTheme.surfaceL0,
  textTheme: AppTypography.lightTextTheme,
  appBarTheme: AppBarTheme(
    backgroundColor: lightAppTheme.surfaceL0,
    foregroundColor: lightAppTheme.contentSecondary,
    elevation: 0,
    centerTitle: true,
    shadowColor: Colors.transparent,
    surfaceTintColor: lightAppTheme.contentSecondary,
    // sets text and icon color to black in light mode
    systemOverlayStyle: AppStyles.darkSystemUIOverlayStyle,
  ),
  textButtonTheme: TextButtonThemeData(
    style: TextButton.styleFrom(
      minimumSize: const Size(32, 16),
    ),
  ),
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: lightAppTheme.surfaceL1,
    isDense: true,
    errorStyle: const TextStyle(fontSize: 0, height: 0.01),
    contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
  ),
  cardTheme: CardThemeData(
    color: lightAppTheme.surfaceL3,
    elevation: 0,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16),
      side: BorderSide(color: lightAppTheme.borderSecondary),
    ),
  ),
  dividerTheme: DividerThemeData(
    color: lightAppTheme.borderTertiary,
    thickness: 1,
  ),
);
