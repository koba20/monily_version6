import 'package:flutter/material.dart';
import 'package:rovvo/src/presentation/resources/res.dart';

/// Dark theme configuration.
final darkAppTheme = AppTheme.dark();

/// Dark theme data.
final ThemeData darkThemeData = ThemeData(
  useMaterial3: true,
  brightness: Brightness.dark,
  extensions: [darkAppTheme],
  colorScheme: ColorScheme.dark(
    primary: darkAppTheme.backgroundBrand,
    secondary: AppColors.brand300,
    surface: darkAppTheme.surfaceL1,
    onSurface: darkAppTheme.contentPrimary,
    error: darkAppTheme.contentNegative,
    onError: darkAppTheme.contentPrimaryInverse,
  ),
  scaffoldBackgroundColor: darkAppTheme.surfaceL0,
  textTheme: AppTypography.darkTextTheme,
  appBarTheme: AppBarTheme(
    backgroundColor: darkAppTheme.surfaceL0,
    foregroundColor: darkAppTheme.contentSecondary,
    elevation: 0,
    centerTitle: true,
    shadowColor: Colors.transparent,
    surfaceTintColor: darkAppTheme.contentSecondary,
    // sets text and icon color to black in light mode
    systemOverlayStyle: AppStyles.lightSystemUIOverlayStyle,
  ),
  textButtonTheme: TextButtonThemeData(
    style: TextButton.styleFrom(
      minimumSize: const Size(32, 16),
    ),
  ),
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: darkAppTheme.surfaceL1,
    isDense: true,
    errorStyle: const TextStyle(fontSize: 0, height: 0.01),
    contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
  ),
  cardTheme: CardThemeData(
    color: darkAppTheme.surfaceL3,
    elevation: 0,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16),
      side: BorderSide(color: darkAppTheme.borderSecondary),
    ),
  ),
  dividerTheme: DividerThemeData(
    color: darkAppTheme.borderSecondary,
    thickness: 1,
  ),
);
