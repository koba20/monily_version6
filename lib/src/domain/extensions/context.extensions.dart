import 'package:flutter/material.dart';
import 'package:rovvo/generated/l10n/app_localizations.dart';

/// Context extension methods for localization and common access patterns.
extension TextExtension on BuildContext? {
  AppLocalizations get l10N => this == null
      ? AppLocalizations.delegate.load(const Locale('en')) as AppLocalizations
      : AppLocalizations.of(this!);
  String get continueText => l10N.continueText;
  String get appName => l10N.appName;
  String get welcomeBack => l10N.welcomeBack;
  String get referAFriendAndEarn => l10N.referAFriendAndEarn;
  String get shareYourReferralCodeWithFriends => l10N.shareYourReferralCodeWithFriends;
  String get yourReferralCode => l10N.yourReferralCode;
  String get copyText => l10N.copyText;
  String get totalReferrals => l10N.totalReferrals;
  String get totalEarned => l10N.totalEarned;
  String get yourReferrals => l10N.yourReferrals;
  String get yourReferralsWillAppearHereOnce => l10N.yourReferralsWillAppearHereOnce;
  String get allText => l10N.allText;
  String get inviteAFriend => l10N.inviteAFriend;
  String get pendingText => l10N.pendingText;
  String get completedText => l10N.completedText;
  String get expiredText => l10N.expiredText;
  String earnedText(String amount) => l10N.earnedText(amount);
}

/// Context extension methods for theme and media query access.
extension ThemeExtension on BuildContext {
  ThemeData get theme => Theme.of(this);

  MediaQueryData get mediaQuery => MediaQuery.of(this);
  double get screenWidth => mediaQuery.size.width;
  double get screenHeight => mediaQuery.size.height;
  EdgeInsets get viewPadding => mediaQuery.viewPadding;
  EdgeInsets get viewInsets => mediaQuery.viewInsets;

  bool get isDarkMode => theme.brightness == Brightness.dark;
}
