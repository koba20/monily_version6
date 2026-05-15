import 'package:flutter/material.dart';
import 'package:rovvo/src/presentation/resources/colors.res.dart';
import 'package:theme_tailor_annotation/theme_tailor_annotation.dart';

part 'app.theme.tailor.dart';

/// App theme extension with semantic color properties.
@TailorMixin()
class AppTheme extends ThemeExtension<AppTheme> with _$AppThemeTailorMixin {
  const AppTheme({
    // Content
    required this.contentPrimary,
    required this.contentSecondary,
    required this.contentTertiary,
    required this.contentPrimaryInverse,
    required this.contentSecondaryInverse,
    required this.contentTertiaryInverse,
    required this.contentDisabled,
    required this.contentBrand,
    required this.contentLink,
    required this.contentLinkHover,
    required this.contentLinkPressed,
    required this.contentInfo,
    required this.contentInfoBold,
    required this.contentNotice,
    required this.contentNoticeBold,
    required this.contentNegative,
    required this.contentNegativeBold,
    required this.contentPositive,
    required this.contentPositiveBold,
    // Background
    required this.backgroundPrimary,
    required this.backgroundHover,
    required this.backgroundPressed,
    required this.backgroundSelected,
    required this.backgroundDisabled,
    required this.backgroundInverse,
    required this.backgroundBrand,
    required this.backgroundBrandHover,
    required this.backgroundBrandPressed,
    required this.backgroundInfo,
    required this.backgroundInfoSubtle,
    required this.backgroundNotice,
    required this.backgroundNoticeSubtle,
    required this.backgroundNegative,
    required this.backgroundNegativeSubtle,
    required this.backgroundPositive,
    required this.backgroundPositiveSubtle,
    // Border
    required this.borderPrimary,
    required this.borderSecondary,
    required this.borderTertiary,
    required this.borderDisabled,
    required this.borderBrand,
    required this.borderInverse,
    required this.borderFocus,
    required this.borderInfo,
    required this.borderNotice,
    required this.borderNegative,
    required this.borderPositive,
    // Surface
    required this.surfaceL0,
    required this.surfaceL1,
    required this.surfaceL2,
    required this.surfaceL3,
    required this.surfaceL4,
    required this.surfaceL5,
    required this.surfaceL6,
    // Overlay
    required this.overlay50,
    required this.overlay50Inverse,
    // Utility Blue
    required this.utilityBlue50,
    required this.utilityBlue100,
    required this.utilityBlue200,
    required this.utilityBlue300,
    required this.utilityBlue400,
    required this.utilityBlue500,
    required this.utilityBlue600,
    required this.utilityBlue700,
    required this.utilityBlue800,
    required this.utilityBlue900,
    required this.utilityBlue950,
    // Utility Purple
    required this.utilityPurple50,
    required this.utilityPurple100,
    required this.utilityPurple200,
    required this.utilityPurple300,
    required this.utilityPurple400,
    required this.utilityPurple500,
    required this.utilityPurple600,
    required this.utilityPurple700,
    required this.utilityPurple800,
    required this.utilityPurple900,
    required this.utilityPurple950,
    // Utility Violet
    required this.utilityViolet50,
    required this.utilityViolet100,
    required this.utilityViolet200,
    required this.utilityViolet300,
    required this.utilityViolet400,
    required this.utilityViolet500,
    required this.utilityViolet600,
    required this.utilityViolet700,
    required this.utilityViolet800,
    required this.utilityViolet900,
    required this.utilityViolet950,
    // Utility Red
    required this.utilityRed50,
    required this.utilityRed100,
    required this.utilityRed200,
    required this.utilityRed300,
    required this.utilityRed400,
    required this.utilityRed500,
    required this.utilityRed600,
    required this.utilityRed700,
    required this.utilityRed800,
    required this.utilityRed900,
    required this.utilityRed950,
    // Utility Pink
    required this.utilityPink50,
    required this.utilityPink100,
    required this.utilityPink200,
    required this.utilityPink300,
    required this.utilityPink400,
    required this.utilityPink500,
    required this.utilityPink600,
    required this.utilityPink700,
    required this.utilityPink800,
    required this.utilityPink900,
    required this.utilityPink950,
    // Utility Orange
    required this.utilityOrange50,
    required this.utilityOrange100,
    required this.utilityOrange200,
    required this.utilityOrange300,
    required this.utilityOrange400,
    required this.utilityOrange500,
    required this.utilityOrange600,
    required this.utilityOrange700,
    required this.utilityOrange800,
    required this.utilityOrange900,
    required this.utilityOrange950,
    // Utility Yellow
    required this.utilityYellow50,
    required this.utilityYellow100,
    required this.utilityYellow200,
    required this.utilityYellow300,
    required this.utilityYellow400,
    required this.utilityYellow500,
    required this.utilityYellow600,
    required this.utilityYellow700,
    required this.utilityYellow800,
    required this.utilityYellow900,
    required this.utilityYellow950,
    // Utility Green
    required this.utilityGreen50,
    required this.utilityGreen100,
    required this.utilityGreen200,
    required this.utilityGreen300,
    required this.utilityGreen400,
    required this.utilityGreen500,
    required this.utilityGreen600,
    required this.utilityGreen700,
    required this.utilityGreen800,
    required this.utilityGreen900,
    required this.utilityGreen950,
    // Utility Teal
    required this.utilityTeal50,
    required this.utilityTeal100,
    required this.utilityTeal200,
    required this.utilityTeal300,
    required this.utilityTeal400,
    required this.utilityTeal500,
    required this.utilityTeal600,
    required this.utilityTeal700,
    required this.utilityTeal800,
    required this.utilityTeal900,
    required this.utilityTeal950,
    // Utility Cyan
    required this.utilityCyan50,
    required this.utilityCyan100,
    required this.utilityCyan200,
    required this.utilityCyan300,
    required this.utilityCyan400,
    required this.utilityCyan500,
    required this.utilityCyan600,
    required this.utilityCyan700,
    required this.utilityCyan800,
    required this.utilityCyan900,
    required this.utilityCyan950,
    // Utility Gray
    required this.utilityGray50,
    required this.utilityGray100,
    required this.utilityGray200,
    required this.utilityGray300,
    required this.utilityGray400,
    required this.utilityGray500,
    required this.utilityGray600,
    required this.utilityGray700,
    required this.utilityGray800,
    required this.utilityGray900,
    // Utility Brand
    required this.utilityBrand50,
    required this.utilityBrand100,
    required this.utilityBrand200,
    required this.utilityBrand300,
    required this.utilityBrand400,
    required this.utilityBrand500,
    required this.utilityBrand600,
    required this.utilityBrand700,
    required this.utilityBrand800,
    required this.utilityBrand900,
    required this.utilityBrand950,
  });

  /// Factory constructor for light theme.
  factory AppTheme.light() => const AppTheme(
    // Content
    contentPrimary: AppColors.neutral900,
    contentSecondary: AppColors.neutral800,
    contentTertiary: AppColors.neutral600,
    contentPrimaryInverse: AppColors.white,
    contentSecondaryInverse: AppColors.neutral100,
    contentTertiaryInverse: AppColors.neutral300,
    contentDisabled: AppColors.neutral300,
    contentBrand: AppColors.brand500,
    contentLink: AppColors.blue500,
    contentLinkHover: AppColors.blue600,
    contentLinkPressed: AppColors.blue700,
    contentInfo: AppColors.blue500,
    contentInfoBold: AppColors.blue600,
    contentNotice: AppColors.orange500,
    contentNoticeBold: AppColors.orange700,
    contentNegative: AppColors.red500,
    contentNegativeBold: AppColors.red600,
    contentPositive: AppColors.green500,
    contentPositiveBold: AppColors.green600,
    // Background
    backgroundPrimary: AppColors.white,
    backgroundHover: AppColors.neutral50,
    backgroundPressed: AppColors.neutral100,
    backgroundSelected: AppColors.brand100,
    backgroundDisabled: AppColors.neutral50,
    backgroundInverse: AppColors.neutral900,
    backgroundBrand: AppColors.brand500,
    backgroundBrandHover: AppColors.brand600,
    backgroundBrandPressed: AppColors.brand700,
    backgroundInfo: AppColors.blue500,
    backgroundInfoSubtle: AppColors.blue100,
    backgroundNotice: AppColors.orange500,
    backgroundNoticeSubtle: AppColors.orange100,
    backgroundNegative: AppColors.red500,
    backgroundNegativeSubtle: AppColors.red100,
    backgroundPositive: AppColors.green500,
    backgroundPositiveSubtle: AppColors.green100,
    // Border
    borderPrimary: AppColors.neutral600,
    borderSecondary: AppColors.neutral400,
    borderTertiary: AppColors.neutral200,
    borderDisabled: AppColors.neutral200,
    borderBrand: AppColors.brand500,
    borderInverse: AppColors.white,
    borderFocus: AppColors.brand500,
    borderInfo: AppColors.blue500,
    borderNotice: AppColors.orange500,
    borderNegative: AppColors.red500,
    borderPositive: AppColors.green500,
    // Surface
    surfaceL0: Color(0xFFFAFAFA),
    surfaceL1: AppColors.white,
    surfaceL2: AppColors.white,
    surfaceL3: AppColors.white,
    surfaceL4: AppColors.white,
    surfaceL5: AppColors.white,
    surfaceL6: AppColors.white,
    // Overlay
    overlay50: AppColors.black50,
    overlay50Inverse: AppColors.white50,
    // Utility Blue
    utilityBlue50: AppColors.blue50,
    utilityBlue100: AppColors.blue100,
    utilityBlue200: AppColors.blue200,
    utilityBlue300: AppColors.blue300,
    utilityBlue400: AppColors.blue400,
    utilityBlue500: AppColors.blue500,
    utilityBlue600: AppColors.blue600,
    utilityBlue700: AppColors.blue700,
    utilityBlue800: AppColors.blue800,
    utilityBlue900: AppColors.blue900,
    utilityBlue950: AppColors.blue950,
    // Utility Purple
    utilityPurple50: AppColors.purple50,
    utilityPurple100: AppColors.purple100,
    utilityPurple200: AppColors.purple200,
    utilityPurple300: AppColors.purple300,
    utilityPurple400: AppColors.purple400,
    utilityPurple500: AppColors.purple500,
    utilityPurple600: AppColors.purple600,
    utilityPurple700: AppColors.purple700,
    utilityPurple800: AppColors.purple800,
    utilityPurple900: AppColors.purple900,
    utilityPurple950: AppColors.purple950,
    // Utility Violet
    utilityViolet50: AppColors.violet50,
    utilityViolet100: AppColors.violet100,
    utilityViolet200: AppColors.violet200,
    utilityViolet300: AppColors.violet300,
    utilityViolet400: AppColors.violet400,
    utilityViolet500: AppColors.violet500,
    utilityViolet600: AppColors.violet600,
    utilityViolet700: AppColors.violet700,
    utilityViolet800: AppColors.violet800,
    utilityViolet900: AppColors.violet900,
    utilityViolet950: AppColors.violet950,
    // Utility Red
    utilityRed50: AppColors.red50,
    utilityRed100: AppColors.red100,
    utilityRed200: AppColors.red200,
    utilityRed300: AppColors.red300,
    utilityRed400: AppColors.red400,
    utilityRed500: AppColors.red500,
    utilityRed600: AppColors.red600,
    utilityRed700: AppColors.red700,
    utilityRed800: AppColors.red800,
    utilityRed900: AppColors.red900,
    utilityRed950: AppColors.red950,
    // Utility Pink
    utilityPink50: AppColors.pink50,
    utilityPink100: AppColors.pink100,
    utilityPink200: AppColors.pink200,
    utilityPink300: AppColors.pink300,
    utilityPink400: AppColors.pink400,
    utilityPink500: AppColors.pink500,
    utilityPink600: AppColors.pink600,
    utilityPink700: AppColors.pink700,
    utilityPink800: AppColors.pink800,
    utilityPink900: AppColors.pink900,
    utilityPink950: AppColors.pink950,
    // Utility Orange
    utilityOrange50: AppColors.orange50,
    utilityOrange100: AppColors.orange100,
    utilityOrange200: AppColors.orange200,
    utilityOrange300: AppColors.orange300,
    utilityOrange400: AppColors.orange400,
    utilityOrange500: AppColors.orange500,
    utilityOrange600: AppColors.orange600,
    utilityOrange700: AppColors.orange700,
    utilityOrange800: AppColors.orange800,
    utilityOrange900: AppColors.orange900,
    utilityOrange950: AppColors.orange950,
    // Utility Yellow
    utilityYellow50: AppColors.yellow50,
    utilityYellow100: AppColors.yellow100,
    utilityYellow200: AppColors.yellow200,
    utilityYellow300: AppColors.yellow300,
    utilityYellow400: AppColors.yellow400,
    utilityYellow500: AppColors.yellow500,
    utilityYellow600: AppColors.yellow600,
    utilityYellow700: AppColors.yellow700,
    utilityYellow800: AppColors.yellow800,
    utilityYellow900: AppColors.yellow900,
    utilityYellow950: AppColors.yellow950,
    // Utility Green
    utilityGreen50: AppColors.green50,
    utilityGreen100: AppColors.green100,
    utilityGreen200: AppColors.green200,
    utilityGreen300: AppColors.green300,
    utilityGreen400: AppColors.green400,
    utilityGreen500: AppColors.green500,
    utilityGreen600: AppColors.green600,
    utilityGreen700: AppColors.green700,
    utilityGreen800: AppColors.green800,
    utilityGreen900: AppColors.green900,
    utilityGreen950: AppColors.green950,
    // Utility Teal
    utilityTeal50: AppColors.teal50,
    utilityTeal100: AppColors.teal100,
    utilityTeal200: AppColors.teal200,
    utilityTeal300: AppColors.teal300,
    utilityTeal400: AppColors.teal400,
    utilityTeal500: AppColors.teal500,
    utilityTeal600: AppColors.teal600,
    utilityTeal700: AppColors.teal700,
    utilityTeal800: AppColors.teal800,
    utilityTeal900: AppColors.teal900,
    utilityTeal950: AppColors.teal950,
    // Utility Cyan
    utilityCyan50: AppColors.cyan50,
    utilityCyan100: AppColors.cyan100,
    utilityCyan200: AppColors.cyan200,
    utilityCyan300: AppColors.cyan300,
    utilityCyan400: AppColors.cyan400,
    utilityCyan500: AppColors.cyan500,
    utilityCyan600: AppColors.cyan600,
    utilityCyan700: AppColors.cyan700,
    utilityCyan800: AppColors.cyan800,
    utilityCyan900: AppColors.cyan900,
    utilityCyan950: AppColors.cyan950,
    // Utility Gray
    utilityGray50: AppColors.neutral50,
    utilityGray100: AppColors.neutral100,
    utilityGray200: AppColors.neutral200,
    utilityGray300: AppColors.neutral300,
    utilityGray400: AppColors.neutral400,
    utilityGray500: AppColors.neutral500,
    utilityGray600: AppColors.neutral600,
    utilityGray700: AppColors.neutral700,
    utilityGray800: AppColors.neutral800,
    utilityGray900: AppColors.neutral900,
    // Utility Brand
    utilityBrand50: AppColors.brand50,
    utilityBrand100: AppColors.brand100,
    utilityBrand200: AppColors.brand200,
    utilityBrand300: AppColors.brand300,
    utilityBrand400: AppColors.brand400,
    utilityBrand500: AppColors.brand500,
    utilityBrand600: AppColors.brand600,
    utilityBrand700: AppColors.brand700,
    utilityBrand800: AppColors.brand800,
    utilityBrand900: AppColors.brand900,
    utilityBrand950: AppColors.brand950,
  );

  /// Factory constructor for dark theme.
  factory AppTheme.dark() => const AppTheme(
    // Content
    contentPrimary: AppColors.white,
    contentSecondary: AppColors.neutral100,
    contentTertiary: AppColors.neutral300,
    contentPrimaryInverse: AppColors.neutral900,
    contentSecondaryInverse: AppColors.neutral800,
    contentTertiaryInverse: AppColors.neutral600,
    contentDisabled: AppColors.neutral700,
    contentBrand: AppColors.brand400,
    contentLink: AppColors.blue400,
    contentLinkHover: AppColors.blue300,
    contentLinkPressed: AppColors.blue200,
    contentInfo: AppColors.blue400,
    contentInfoBold: AppColors.blue300,
    contentNotice: AppColors.orange400,
    contentNoticeBold: AppColors.orange300,
    contentNegative: AppColors.red400,
    contentNegativeBold: AppColors.red300,
    contentPositive: AppColors.green400,
    contentPositiveBold: AppColors.green300,
    // Background
    backgroundPrimary: AppColors.neutral900,
    backgroundHover: AppColors.neutral800,
    backgroundPressed: AppColors.neutral700,
    backgroundSelected: AppColors.brand800,
    backgroundDisabled: AppColors.neutral800,
    backgroundInverse: AppColors.white,
    backgroundBrand: AppColors.brand400,
    backgroundBrandHover: AppColors.brand300,
    backgroundBrandPressed: AppColors.brand200,
    backgroundInfo: AppColors.blue400,
    backgroundInfoSubtle: AppColors.blue800,
    backgroundNotice: AppColors.orange400,
    backgroundNoticeSubtle: AppColors.orange800,
    backgroundNegative: AppColors.red400,
    backgroundNegativeSubtle: AppColors.red800,
    backgroundPositive: AppColors.green400,
    backgroundPositiveSubtle: AppColors.green800,
    // Border
    borderPrimary: AppColors.neutral400,
    borderSecondary: AppColors.neutral600,
    borderTertiary: AppColors.neutral800,
    borderDisabled: AppColors.neutral700,
    borderBrand: AppColors.brand400,
    borderInverse: AppColors.neutral900,
    borderFocus: AppColors.brand400,
    borderInfo: AppColors.blue400,
    borderNotice: AppColors.orange400,
    borderNegative: AppColors.red400,
    borderPositive: AppColors.green400,
    // Surface
    surfaceL0: AppColors.neutral950,
    surfaceL1: AppColors.neutral900,
    surfaceL2: AppColors.neutral850,
    surfaceL3: AppColors.neutral800,
    surfaceL4: AppColors.neutral750,
    surfaceL5: AppColors.neutral700,
    surfaceL6: AppColors.neutral650,
    // Overlay
    overlay50: AppColors.black50,
    overlay50Inverse: AppColors.white50,
    // Utility Blue (inverted for dark mode)
    utilityBlue50: AppColors.blue950,
    utilityBlue100: AppColors.blue900,
    utilityBlue200: AppColors.blue800,
    utilityBlue300: AppColors.blue700,
    utilityBlue400: AppColors.blue600,
    utilityBlue500: AppColors.blue500,
    utilityBlue600: AppColors.blue400,
    utilityBlue700: AppColors.blue300,
    utilityBlue800: AppColors.blue200,
    utilityBlue900: AppColors.blue100,
    utilityBlue950: AppColors.blue50,
    // Utility Purple (inverted for dark mode)
    utilityPurple50: AppColors.purple950,
    utilityPurple100: AppColors.purple900,
    utilityPurple200: AppColors.purple800,
    utilityPurple300: AppColors.purple700,
    utilityPurple400: AppColors.purple600,
    utilityPurple500: AppColors.purple500,
    utilityPurple600: AppColors.purple400,
    utilityPurple700: AppColors.purple300,
    utilityPurple800: AppColors.purple200,
    utilityPurple900: AppColors.purple100,
    utilityPurple950: AppColors.purple50,
    // Utility Violet (inverted for dark mode)
    utilityViolet50: AppColors.violet950,
    utilityViolet100: AppColors.violet900,
    utilityViolet200: AppColors.violet800,
    utilityViolet300: AppColors.violet700,
    utilityViolet400: AppColors.violet600,
    utilityViolet500: AppColors.violet500,
    utilityViolet600: AppColors.violet400,
    utilityViolet700: AppColors.violet300,
    utilityViolet800: AppColors.violet200,
    utilityViolet900: AppColors.violet100,
    utilityViolet950: AppColors.violet50,
    // Utility Red (inverted for dark mode)
    utilityRed50: AppColors.red950,
    utilityRed100: AppColors.red900,
    utilityRed200: AppColors.red800,
    utilityRed300: AppColors.red700,
    utilityRed400: AppColors.red600,
    utilityRed500: AppColors.red500,
    utilityRed600: AppColors.red400,
    utilityRed700: AppColors.red300,
    utilityRed800: AppColors.red200,
    utilityRed900: AppColors.red100,
    utilityRed950: AppColors.red50,
    // Utility Pink (inverted for dark mode)
    utilityPink50: AppColors.pink950,
    utilityPink100: AppColors.pink900,
    utilityPink200: AppColors.pink800,
    utilityPink300: AppColors.pink700,
    utilityPink400: AppColors.pink600,
    utilityPink500: AppColors.pink500,
    utilityPink600: AppColors.pink400,
    utilityPink700: AppColors.pink300,
    utilityPink800: AppColors.pink200,
    utilityPink900: AppColors.pink100,
    utilityPink950: AppColors.pink50,
    // Utility Orange (inverted for dark mode)
    utilityOrange50: AppColors.orange950,
    utilityOrange100: AppColors.orange900,
    utilityOrange200: AppColors.orange800,
    utilityOrange300: AppColors.orange700,
    utilityOrange400: AppColors.orange600,
    utilityOrange500: AppColors.orange500,
    utilityOrange600: AppColors.orange400,
    utilityOrange700: AppColors.orange300,
    utilityOrange800: AppColors.orange200,
    utilityOrange900: AppColors.orange100,
    utilityOrange950: AppColors.orange50,
    // Utility Yellow (inverted for dark mode)
    utilityYellow50: AppColors.yellow950,
    utilityYellow100: AppColors.yellow900,
    utilityYellow200: AppColors.yellow800,
    utilityYellow300: AppColors.yellow700,
    utilityYellow400: AppColors.yellow600,
    utilityYellow500: AppColors.yellow500,
    utilityYellow600: AppColors.yellow400,
    utilityYellow700: AppColors.yellow300,
    utilityYellow800: AppColors.yellow200,
    utilityYellow900: AppColors.yellow100,
    utilityYellow950: AppColors.yellow50,
    // Utility Green (inverted for dark mode)
    utilityGreen50: AppColors.green950,
    utilityGreen100: AppColors.green900,
    utilityGreen200: AppColors.green800,
    utilityGreen300: AppColors.green700,
    utilityGreen400: AppColors.green600,
    utilityGreen500: AppColors.green500,
    utilityGreen600: AppColors.green400,
    utilityGreen700: AppColors.green300,
    utilityGreen800: AppColors.green200,
    utilityGreen900: AppColors.green100,
    utilityGreen950: AppColors.green50,
    // Utility Teal (inverted for dark mode)
    utilityTeal50: AppColors.teal950,
    utilityTeal100: AppColors.teal900,
    utilityTeal200: AppColors.teal800,
    utilityTeal300: AppColors.teal700,
    utilityTeal400: AppColors.teal600,
    utilityTeal500: AppColors.teal500,
    utilityTeal600: AppColors.teal400,
    utilityTeal700: AppColors.teal300,
    utilityTeal800: AppColors.teal200,
    utilityTeal900: AppColors.teal100,
    utilityTeal950: AppColors.teal50,
    // Utility Cyan (inverted for dark mode)
    utilityCyan50: AppColors.cyan950,
    utilityCyan100: AppColors.cyan900,
    utilityCyan200: AppColors.cyan800,
    utilityCyan300: AppColors.cyan700,
    utilityCyan400: AppColors.cyan600,
    utilityCyan500: AppColors.cyan500,
    utilityCyan600: AppColors.cyan400,
    utilityCyan700: AppColors.cyan300,
    utilityCyan800: AppColors.cyan200,
    utilityCyan900: AppColors.cyan100,
    utilityCyan950: AppColors.cyan50,
    // Utility Gray (inverted for dark mode)
    utilityGray50: AppColors.neutral950,
    utilityGray100: AppColors.neutral900,
    utilityGray200: AppColors.neutral800,
    utilityGray300: AppColors.neutral700,
    utilityGray400: AppColors.neutral600,
    utilityGray500: AppColors.neutral500,
    utilityGray600: AppColors.neutral400,
    utilityGray700: AppColors.neutral300,
    utilityGray800: AppColors.neutral200,
    utilityGray900: AppColors.neutral100,
    // Utility Brand (inverted for dark mode)
    utilityBrand50: AppColors.brand950,
    utilityBrand100: AppColors.brand900,
    utilityBrand200: AppColors.brand800,
    utilityBrand300: AppColors.brand700,
    utilityBrand400: AppColors.brand600,
    utilityBrand500: AppColors.brand500,
    utilityBrand600: AppColors.brand400,
    utilityBrand700: AppColors.brand300,
    utilityBrand800: AppColors.brand200,
    utilityBrand900: AppColors.brand100,
    utilityBrand950: AppColors.brand50,
  );

  /// Factory constructor based on theme mode.
  factory AppTheme.fromMode(ThemeMode mode) {
    return switch (mode) {
      ThemeMode.light => AppTheme.light(),
      ThemeMode.dark => AppTheme.dark(),
      ThemeMode.system => AppTheme.light(), // Default to light
    };
  }

  // Content
  @override
  final Color contentPrimary;
  @override
  final Color contentSecondary;
  @override
  final Color contentTertiary;
  @override
  final Color contentPrimaryInverse;
  @override
  final Color contentSecondaryInverse;
  @override
  final Color contentTertiaryInverse;
  @override
  final Color contentDisabled;
  @override
  final Color contentBrand;
  @override
  final Color contentLink;
  @override
  final Color contentLinkHover;
  @override
  final Color contentLinkPressed;
  @override
  final Color contentInfo;
  @override
  final Color contentInfoBold;
  @override
  final Color contentNotice;
  @override
  final Color contentNoticeBold;
  @override
  final Color contentNegative;
  @override
  final Color contentNegativeBold;
  @override
  final Color contentPositive;
  @override
  final Color contentPositiveBold;

  // Background
  @override
  final Color backgroundPrimary;
  @override
  final Color backgroundHover;
  @override
  final Color backgroundPressed;
  @override
  final Color backgroundSelected;
  @override
  final Color backgroundDisabled;
  @override
  final Color backgroundInverse;
  @override
  final Color backgroundBrand;
  @override
  final Color backgroundBrandHover;
  @override
  final Color backgroundBrandPressed;
  @override
  final Color backgroundInfo;
  @override
  final Color backgroundInfoSubtle;
  @override
  final Color backgroundNotice;
  @override
  final Color backgroundNoticeSubtle;
  @override
  final Color backgroundNegative;
  @override
  final Color backgroundNegativeSubtle;
  @override
  final Color backgroundPositive;
  @override
  final Color backgroundPositiveSubtle;

  // Border
  @override
  final Color borderPrimary;
  @override
  final Color borderSecondary;
  @override
  final Color borderTertiary;
  @override
  final Color borderDisabled;
  @override
  final Color borderBrand;
  @override
  final Color borderInverse;
  @override
  final Color borderFocus;
  @override
  final Color borderInfo;
  @override
  final Color borderNotice;
  @override
  final Color borderNegative;
  @override
  final Color borderPositive;

  // Surface
  @override
  final Color surfaceL0;
  @override
  final Color surfaceL1;
  @override
  final Color surfaceL2;
  @override
  final Color surfaceL3;
  @override
  final Color surfaceL4;
  @override
  final Color surfaceL5;
  @override
  final Color surfaceL6;

  // Overlay
  @override
  final Color overlay50;
  @override
  final Color overlay50Inverse;

  // Utility Blue
  @override
  final Color utilityBlue50;
  @override
  final Color utilityBlue100;
  @override
  final Color utilityBlue200;
  @override
  final Color utilityBlue300;
  @override
  final Color utilityBlue400;
  @override
  final Color utilityBlue500;
  @override
  final Color utilityBlue600;
  @override
  final Color utilityBlue700;
  @override
  final Color utilityBlue800;
  @override
  final Color utilityBlue900;
  @override
  final Color utilityBlue950;

  // Utility Purple
  @override
  final Color utilityPurple50;
  @override
  final Color utilityPurple100;
  @override
  final Color utilityPurple200;
  @override
  final Color utilityPurple300;
  @override
  final Color utilityPurple400;
  @override
  final Color utilityPurple500;
  @override
  final Color utilityPurple600;
  @override
  final Color utilityPurple700;
  @override
  final Color utilityPurple800;
  @override
  final Color utilityPurple900;
  @override
  final Color utilityPurple950;

  // Utility Violet
  @override
  final Color utilityViolet50;
  @override
  final Color utilityViolet100;
  @override
  final Color utilityViolet200;
  @override
  final Color utilityViolet300;
  @override
  final Color utilityViolet400;
  @override
  final Color utilityViolet500;
  @override
  final Color utilityViolet600;
  @override
  final Color utilityViolet700;
  @override
  final Color utilityViolet800;
  @override
  final Color utilityViolet900;
  @override
  final Color utilityViolet950;

  // Utility Red
  @override
  final Color utilityRed50;
  @override
  final Color utilityRed100;
  @override
  final Color utilityRed200;
  @override
  final Color utilityRed300;
  @override
  final Color utilityRed400;
  @override
  final Color utilityRed500;
  @override
  final Color utilityRed600;
  @override
  final Color utilityRed700;
  @override
  final Color utilityRed800;
  @override
  final Color utilityRed900;
  @override
  final Color utilityRed950;

  // Utility Pink
  @override
  final Color utilityPink50;
  @override
  final Color utilityPink100;
  @override
  final Color utilityPink200;
  @override
  final Color utilityPink300;
  @override
  final Color utilityPink400;
  @override
  final Color utilityPink500;
  @override
  final Color utilityPink600;
  @override
  final Color utilityPink700;
  @override
  final Color utilityPink800;
  @override
  final Color utilityPink900;
  @override
  final Color utilityPink950;

  // Utility Orange
  @override
  final Color utilityOrange50;
  @override
  final Color utilityOrange100;
  @override
  final Color utilityOrange200;
  @override
  final Color utilityOrange300;
  @override
  final Color utilityOrange400;
  @override
  final Color utilityOrange500;
  @override
  final Color utilityOrange600;
  @override
  final Color utilityOrange700;
  @override
  final Color utilityOrange800;
  @override
  final Color utilityOrange900;
  @override
  final Color utilityOrange950;

  // Utility Yellow
  @override
  final Color utilityYellow50;
  @override
  final Color utilityYellow100;
  @override
  final Color utilityYellow200;
  @override
  final Color utilityYellow300;
  @override
  final Color utilityYellow400;
  @override
  final Color utilityYellow500;
  @override
  final Color utilityYellow600;
  @override
  final Color utilityYellow700;
  @override
  final Color utilityYellow800;
  @override
  final Color utilityYellow900;
  @override
  final Color utilityYellow950;

  // Utility Green
  @override
  final Color utilityGreen50;
  @override
  final Color utilityGreen100;
  @override
  final Color utilityGreen200;
  @override
  final Color utilityGreen300;
  @override
  final Color utilityGreen400;
  @override
  final Color utilityGreen500;
  @override
  final Color utilityGreen600;
  @override
  final Color utilityGreen700;
  @override
  final Color utilityGreen800;
  @override
  final Color utilityGreen900;
  @override
  final Color utilityGreen950;

  // Utility Teal
  @override
  final Color utilityTeal50;
  @override
  final Color utilityTeal100;
  @override
  final Color utilityTeal200;
  @override
  final Color utilityTeal300;
  @override
  final Color utilityTeal400;
  @override
  final Color utilityTeal500;
  @override
  final Color utilityTeal600;
  @override
  final Color utilityTeal700;
  @override
  final Color utilityTeal800;
  @override
  final Color utilityTeal900;
  @override
  final Color utilityTeal950;

  // Utility Cyan
  @override
  final Color utilityCyan50;
  @override
  final Color utilityCyan100;
  @override
  final Color utilityCyan200;
  @override
  final Color utilityCyan300;
  @override
  final Color utilityCyan400;
  @override
  final Color utilityCyan500;
  @override
  final Color utilityCyan600;
  @override
  final Color utilityCyan700;
  @override
  final Color utilityCyan800;
  @override
  final Color utilityCyan900;
  @override
  final Color utilityCyan950;

  // Utility Gray
  @override
  final Color utilityGray50;
  @override
  final Color utilityGray100;
  @override
  final Color utilityGray200;
  @override
  final Color utilityGray300;
  @override
  final Color utilityGray400;
  @override
  final Color utilityGray500;
  @override
  final Color utilityGray600;
  @override
  final Color utilityGray700;
  @override
  final Color utilityGray800;
  @override
  final Color utilityGray900;

  // Utility Brand
  @override
  final Color utilityBrand50;
  @override
  final Color utilityBrand100;
  @override
  final Color utilityBrand200;
  @override
  final Color utilityBrand300;
  @override
  final Color utilityBrand400;
  @override
  final Color utilityBrand500;
  @override
  final Color utilityBrand600;
  @override
  final Color utilityBrand700;
  @override
  final Color utilityBrand800;
  @override
  final Color utilityBrand900;
  @override
  final Color utilityBrand950;
}
