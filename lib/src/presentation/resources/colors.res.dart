import 'package:flutter/material.dart';

/// App color palette based on design system primitives.
abstract class AppColors {
  // Primary Colors
  static const Color black = Color(0xFF000000);
  static const Color black50 = Color(0x80000000);
  static const Color white = Color(0xFFFFFFFF);
  static const Color white50 = Color(0x80FFFFFF);

  // Brand Colors
  static const Color brand50 = Color(0xFFFFF1E6);
  static const Color brand100 = Color(0xFFFED2B0);
  static const Color brand200 = Color(0xFFFEBD8A);
  static const Color brand300 = Color(0xFFFE9F55);
  static const Color brand400 = Color(0xFFFD8C34);
  static const Color brand500 = Color(0xFFFD6F01);
  static const Color brand600 = Color(0xFFE66501);
  static const Color brand700 = Color(0xFFB44F01);
  static const Color brand800 = Color(0xFFA04601);
  static const Color brand900 = Color(0xFF8B3D01);
  static const Color brand950 = Color(0xFF6A2F00);

  // Neutral Colors
  static const Color neutral50 = Color(0xFFF2F2F2);
  static const Color neutral100 = Color(0xFFE5E5E5);
  static const Color neutral150 = Color(0xFFD9D9D9);
  static const Color neutral200 = Color(0xFFCCCCCC);
  static const Color neutral250 = Color(0xFFBFBFBF);
  static const Color neutral300 = Color(0xFFB2B2B2);
  static const Color neutral350 = Color(0xFFA6A6A6);
  static const Color neutral400 = Color(0xFF999999);
  static const Color neutral450 = Color(0xFF8C8C8C);
  static const Color neutral500 = Color(0xFF808080);
  static const Color neutral550 = Color(0xFF737373);
  static const Color neutral600 = Color(0xFF666666);
  static const Color neutral650 = Color(0xFF595959);
  static const Color neutral700 = Color(0xFF4D4D4D);
  static const Color neutral750 = Color(0xFF404040);
  static const Color neutral800 = Color(0xFF333333);
  static const Color neutral820 = Color(0xFF232323);
  static const Color neutral850 = Color(0xFF262626);
  static const Color neutral900 = Color(0xFF1A1A1A);
  static const Color neutral950 = Color(0xFF0D0D0D);

  // Blue Colors
  static const Color blue50 = Color(0xFFEBEEFF);
  static const Color blue100 = Color(0xFFD6DDFF);
  static const Color blue200 = Color(0xFFADBBFF);
  static const Color blue300 = Color(0xFF8599FF);
  static const Color blue400 = Color(0xFF5C77FF);
  static const Color blue500 = Color(0xFF3355FF);
  static const Color blue600 = Color(0xFF2944CC);
  static const Color blue700 = Color(0xFF1F3399);
  static const Color blue800 = Color(0xFF1A2B80);
  static const Color blue900 = Color(0xFF142266);
  static const Color blue950 = Color(0xFF0A1133);

  // Purple Colors
  static const Color purple50 = Color(0xFFF2EBFF);
  static const Color purple100 = Color(0xFFE4D6FF);
  static const Color purple200 = Color(0xFFC9ADFF);
  static const Color purple300 = Color(0xFFAD85FF);
  static const Color purple400 = Color(0xFF925CFF);
  static const Color purple500 = Color(0xFF7733FF);
  static const Color purple600 = Color(0xFF5F29CC);
  static const Color purple700 = Color(0xFF471F99);
  static const Color purple800 = Color(0xFF3C1A80);
  static const Color purple900 = Color(0xFF301466);
  static const Color purple950 = Color(0xFF180A33);

  // Violet Colors
  static const Color violet50 = Color(0xFFF8EBFF);
  static const Color violet100 = Color(0xFFF1D6FF);
  static const Color violet200 = Color(0xFFE4ADFF);
  static const Color violet300 = Color(0xFFD685FF);
  static const Color violet400 = Color(0xFFC95CFF);
  static const Color violet500 = Color(0xFFBB33FF);
  static const Color violet600 = Color(0xFF9629CC);
  static const Color violet700 = Color(0xFF701F99);
  static const Color violet800 = Color(0xFF5E1A80);
  static const Color violet900 = Color(0xFF4B1466);
  static const Color violet950 = Color(0xFF250A33);

  // Red Colors
  static const Color red50 = Color(0xFFFDE6E6);
  static const Color red100 = Color(0xFFFACCCC);
  static const Color red200 = Color(0xFFF59999);
  static const Color red300 = Color(0xFFEF6666);
  static const Color red400 = Color(0xFFEA3333);
  static const Color red500 = Color(0xFFE50000);
  static const Color red600 = Color(0xFFB70000);
  static const Color red700 = Color(0xFF890000);
  static const Color red800 = Color(0xFF730000);
  static const Color red900 = Color(0xFF5C0000);
  static const Color red950 = Color(0xFF2E0000);

  // Pink Colors
  static const Color pink50 = Color(0xFFFFEBEE);
  static const Color pink100 = Color(0xFFFFD6DD);
  static const Color pink200 = Color(0xFFFFADBB);
  static const Color pink300 = Color(0xFFFF8599);
  static const Color pink400 = Color(0xFFFF5C77);
  static const Color pink500 = Color(0xFFFF3355);
  static const Color pink600 = Color(0xFFCC2944);
  static const Color pink700 = Color(0xFF991F33);
  static const Color pink800 = Color(0xFF801A2B);
  static const Color pink900 = Color(0xFF661422);
  static const Color pink950 = Color(0xFF330A11);

  // Orange Colors
  static const Color orange50 = Color(0xFFFFF3E6);
  static const Color orange100 = Color(0xFFFFE6CC);
  static const Color orange200 = Color(0xFFFFCC99);
  static const Color orange300 = Color(0xFFFFB366);
  static const Color orange400 = Color(0xFFFF9933);
  static const Color orange500 = Color(0xFFFF8000);
  static const Color orange600 = Color(0xFFCC6600);
  static const Color orange700 = Color(0xFF994D00);
  static const Color orange800 = Color(0xFF804000);
  static const Color orange900 = Color(0xFF663300);
  static const Color orange950 = Color(0xFF331A00);

  // Yellow Colors
  static const Color yellow50 = Color(0xFFFFFAE6);
  static const Color yellow100 = Color(0xFFFFF5CC);
  static const Color yellow200 = Color(0xFFFFEB99);
  static const Color yellow300 = Color(0xFFFFE066);
  static const Color yellow400 = Color(0xFFFFD633);
  static const Color yellow500 = Color(0xFFFFCC00);
  static const Color yellow600 = Color(0xFFCCA300);
  static const Color yellow700 = Color(0xFF997A00);
  static const Color yellow800 = Color(0xFF806600);
  static const Color yellow900 = Color(0xFF665200);
  static const Color yellow950 = Color(0xFF332900);

  // Green Colors
  static const Color green50 = Color(0xFFE6F5EB);
  static const Color green100 = Color(0xFFCCEBD6);
  static const Color green200 = Color(0xFF99D6AD);
  static const Color green300 = Color(0xFF66C285);
  static const Color green400 = Color(0xFF33AD5C);
  static const Color green500 = Color(0xFF009933);
  static const Color green600 = Color(0xFF007A29);
  static const Color green650 = Color(0xFF247A41);
  static const Color green700 = Color(0xFF005C1F);
  static const Color green800 = Color(0xFF004D1A);
  static const Color green900 = Color(0xFF003D14);
  static const Color green950 = Color(0xFF001F0A);

  // Teal Colors
  static const Color teal50 = Color(0xFFE6FAFA);
  static const Color teal100 = Color(0xFFCCF5F5);
  static const Color teal200 = Color(0xFF99EBEB);
  static const Color teal300 = Color(0xFF66E0E0);
  static const Color teal400 = Color(0xFF33D6D6);
  static const Color teal500 = Color(0xFF00CCCC);
  static const Color teal600 = Color(0xFF00A3A3);
  static const Color teal700 = Color(0xFF007A7A);
  static const Color teal800 = Color(0xFF006666);
  static const Color teal900 = Color(0xFF005252);
  static const Color teal950 = Color(0xFF002929);

  // Cyan Colors
  static const Color cyan50 = Color(0xFFE6F7FF);
  static const Color cyan100 = Color(0xFFCCEEFF);
  static const Color cyan200 = Color(0xFF99DDFF);
  static const Color cyan300 = Color(0xFF66CCFF);
  static const Color cyan400 = Color(0xFF33BBFF);
  static const Color cyan500 = Color(0xFF00AAFF);
  static const Color cyan600 = Color(0xFF0088CC);
  static const Color cyan700 = Color(0xFF006699);
  static const Color cyan800 = Color(0xFF005580);
  static const Color cyan900 = Color(0xFF004466);
  static const Color cyan950 = Color(0xFF002233);

  // Transparent
  static const Color transparent = Colors.transparent;

  // Other Colors
  static const Color rose500 = Color(0xFFC14A5D);
  static const Color rose700 = Color(0xFFAF3026);
}
