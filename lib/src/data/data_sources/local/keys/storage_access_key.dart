import 'package:rovvo/src/data/data_sources/local/keys/storage_access_group.dart';

/// Keys for accessing stored values.
enum StorageAccessKey {
  // Encrypted stuff
  secret('rovvo_secret', group: StorageAccessGroup.encrypted),
  authToken('auth_token', group: StorageAccessGroup.encrypted),
  // User Data
  user('user', group: StorageAccessGroup.userData),
  userLocation('userLocation', group: StorageAccessGroup.userData),

  sessionExpiry('session_expiry', group: StorageAccessGroup.authentication),
  biometricsAuth('biometrics_auth', group: StorageAccessGroup.authentication),
  biometricsAuthPreference('biometrics_auth_preference', group: StorageAccessGroup.authentication),
  deviceBiometricEnabled('device_biometric_enabled', group: StorageAccessGroup.authentication),
  availableBiometrics('available_biometrics', group: StorageAccessGroup.authentication),

  // Tokens
  fcmToken('fcm_token', group: StorageAccessGroup.tokens),
  deviceId('device_id', group: StorageAccessGroup.tokens),

  // Preferences
  appTheme('app_theme', group: StorageAccessGroup.preferences),
  appLocale('app_locale', group: StorageAccessGroup.preferences),
  appLanguage('app_language', group: StorageAccessGroup.preferences),
  walletBalanceVisibility('walletBalanceVisibility', group: StorageAccessGroup.preferences),

  // Usage Data
  hasCompletedOnboarding('has_completed_onboarding', group: StorageAccessGroup.usageData),
  lastOpenedAt('last_opened_at', group: StorageAccessGroup.usageData)
  ;

  const StorageAccessKey(
    this.accessKey, {
    required this.group,
  });

  final String accessKey;
  final StorageAccessGroup group;

  bool get isEncrypted => group.isEncrypted;
}
