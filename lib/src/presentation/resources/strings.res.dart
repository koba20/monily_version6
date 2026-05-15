/// Non-localized string constants.
abstract class AppStrings {
  // App Info
  static const String appName = 'rovvo';

  // Error messages (fallbacks)
  static const String genericError = 'Something went wrong. Please try again.';
  static const String networkError = 'Please check your internet connection.';
  static const String timeoutError = 'Request timed out. Please try again.';

  // Validation messages
  static const String requiredField = 'This field is required';
  static const String invalidEmail = 'Please enter a valid email address';
  static const String invalidPhone = 'Please enter a valid phone number';
  static const String passwordTooShort = 'Password must be at least 8 characters';
}

const otpLength = 6;
const pinLength = 4;
const otpRetryInterval = 59;
const passwordFormat =
    r'Password should be made up of alphabets and numbers of 8 characters (Acceptable characters are A-Z, a-z, 1-9, ! @ # $ * _).';
const passwordSupportedSpecialCharRegEx = r'@\$#!%*?&_';
const passwordUnsupportedSpecialCharRegEx = '[^\\w\\s$passwordSupportedSpecialCharRegEx]';
const passwordRegEx =
    '^(?=.*[a-z])(?=.*[A-Z])(?=.*\\d)(?=.*[$passwordSupportedSpecialCharRegEx])[A-Za-z\\d$passwordSupportedSpecialCharRegEx]{8,}\$';
const nameRegEx = r"^[\p{L} '\-.]$";
const nameInputValidationRegEx = r"^\p{L}+(?:['‘’\-.]\p{L}*)*(?: +\p{L}+(?:['‘’\-.]\p{L}*)*)* *$";
const emailRegEx = '[a-zA-Z@0-9._ ]';

const supportEmail = 'support@myrovvo.com';
const supportPhoneNumber = '+2342017003101';

const privacyPolicyUrl = 'https://www.myrovvo.com/privacy';
const termsOfServiceUrl = 'https://www.myrovvo.com/terms';
const websiteUrl = 'https://www.myrovvo.com';
const linkedinUrl = 'https://www.linkedin.com/company/rovvo/';
const facebookUrl = 'https://web.facebook.com/rovvo';
const xUrl = 'https://x.com/myrovvo';
const instagramUrl = 'https://www.instagram.com/myrovvo/';
const appstoreUrl = 'https://apps.apple.com/ng/app/myrovvo/id6747273226';
const playStoreUrl = 'https://play.google.com/store/apps/details?id=com.app.rovvo';
