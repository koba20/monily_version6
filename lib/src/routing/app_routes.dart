part of 'app_pages.dart';

/// Route constants.
abstract class Routes {
  // Core
  static const splash = '/splash';
  static const onboarding = '/';

  // Authentication
  static const login = '/auth/login';
  static const signUp = '/auth/sign-up';
  static const selectCountry = '/auth/sign-up/select-country';
  static const aboutUser = '/auth/sign-up/user-info';
  static const enterPhone = '/auth/sign-up/enter-phone-number';
  static const forgotPasswordInit = '/auth/forgot-password';
  static const verifyEmailOtp = '/auth/verify-email';
  static const verifyPhoneOtp = '/auth/verify-phone';
  static const updatePassword = '/auth/update-password';
  static const updatePasswordOutcome = '/auth/update-password/outcome';
  static const setupPinAuth = '/auth/pin/setup';
  static const commonPinNudge = '/auth/pin/setup/common-pin-modal';
  static const confirmPinAuth = '/auth/pin/setup/confirm';
  static const changePinAuth = '/auth/pin/reset/enter-current-pin';
  static const resetPinSuccess = '/auth/pin/reset/success';
  static const signInViaPin = '/auth/pin/sign-in';
  static const accountCreated = '/auth/account-created';

  // Dashboard
  static const dashboard = '/app';
  static const wallet = '/app/home';
  static const profile = '/app/profile';
  static const cards = '/app/cards';

  // Account Verification
  static const verifyAccount = '/app/verify-account';

  // Wallet
  static const walletOptions = '$wallet/options';
  static const walletTransactions = '$wallet/transactions';
  static const viewTransactionDetails = '$wallet/transactions/details';

  // Referrals
  static const referrals = '$dashboard/referrals';

  // Profile
  static const logout = '$profile/logout';
  static const changeProfilePicture = '$profile/change-picture';
  static const editPersonalDetails = '$profile/edit-personal-details';
  static const support = '$profile/support';
  static const rates = '$profile/rates';
  static const appPreferences = '$profile/app-preferences';
  static const changeAppTheme = '$appPreferences/change-theme';
  static const changeLanguage = '$appPreferences/change-language';
  static const accountLimits = '$profile/account-limits';
  static const manageDevices = '$profile/manage-devices';
  static const startAccountDeletion = '$profile/delete-account/confirm';
  static const deleteAccount = '$profile/delete-account';

  // Utility
  static const modalDropdown = 'modal-dropdown';
}
