import 'dart:convert' show jsonDecode, jsonEncode;
import 'dart:developer' show log;

import 'package:get/get.dart';
import 'package:local_auth/local_auth.dart' show BiometricType;
import 'package:rovvo/src/data/data_sources/local/keys/storage_access_group.dart';
import 'package:rovvo/src/data/data_sources/local/keys/storage_access_key.dart';
import 'package:rovvo/src/data/data_sources/local/providers/hive_storage_provider.dart';
import 'package:rovvo/src/data/data_sources/local/providers/storage_provider.dart';
import 'package:rovvo/src/data/dtos/auth/auth.dart';
import 'package:rovvo/src/data/dtos/user/user.dto.dart';
import 'package:rovvo/src/domain/utilities/typedefs.dart';

final keyValueStorageService = Get.find<KeyValueStorageService>();

/// Service for storing and retrieving key-value data.
class KeyValueStorageService extends GetxService {
  KeyValueStorageService({
    KeyValueStorageProvider? provider,
  }) : _provider = provider ?? HiveStorageProvider();

  late final KeyValueStorageProvider _provider;

  /// Initialize the storage provider.
  Future<void> initStorage() async {
    await _provider.init();
  }

  @override
  Future<void> onClose() async {
    await _provider.close();
    super.onClose();
  }

  bool isAppPINLocked() {
    // TODO(nino): check this later
    final user = getLocalUser();
    return user != null;
  }

  // ==================== User Data ====================

  /// Get the cached local user.
  UserDto? getLocalUser() {
    final data = _provider.get<String>(StorageAccessKey.user);
    if (data == null) return null;

    try {
      return UserDto.fromJson(jsonDecode(data) as JSON);
    } catch (e) {
      log('Error parsing cached user: $e');
      return null;
    }
  }

  /// Cache the user data locally.
  Future<void> cacheLocalUser(UserDto user) async {
    await _provider.put(StorageAccessKey.user, jsonEncode(user.toJson()));
  }

  /// Clear the cached user data.
  Future<void> clearLocalUser() async {
    await _provider.delete(StorageAccessKey.user);
  }

  // ==================== Authentication ====================

  /// Get the auth token from encrypted storage.
  TokenResponseDto? getAuthToken() {
    final tokenJson = _provider.get<String>(StorageAccessKey.authToken);

    if (tokenJson == null) return null;

    try {
      return TokenResponseDto.fromJson(jsonDecode(tokenJson) as JSON);
    } catch (e) {
      log('Error parsing auth token: $e');
      return null;
    }
  }

  /// Store the auth token securely.
  Future<void> saveAuthToken(TokenResponseDto token) async {
    await _provider.put(
      StorageAccessKey.authToken,
      jsonEncode(token.toJson()),
    );
  }

  /// Clear all authentication data.
  Future<void> deleteAuthToken() async {
    await _provider.delete(StorageAccessKey.authToken);
  }

  // ==================== FCM & Device ====================

  /// Get the FCM token.
  String? getFCMToken() {
    return _provider.get<String>(StorageAccessKey.fcmToken);
  }

  /// Set the FCM token.
  Future<void> setFCMToken(String token) async {
    await _provider.put(StorageAccessKey.fcmToken, token);
  }

  /// Get the device ID.
  String? getDeviceId() {
    return _provider.get<String>(StorageAccessKey.deviceId);
  }

  /// Set the device ID.
  Future<void> setDeviceId(String deviceId) async {
    await _provider.put(StorageAccessKey.deviceId, deviceId);
  }

  // ==================== Language ====================

  /// Get the app language.
  String getLanguage() {
    return _provider.get<String>(StorageAccessKey.appLanguage) ?? 'en';
  }

  /// Set the app language.
  Future<void> setLanguage(String language) async {
    await _provider.put(StorageAccessKey.appLanguage, language);
  }

  // ==================== Biometrics ====================

  void enableBiometricsAuth() {
    _provider.put<bool>(StorageAccessKey.biometricsAuth, true);
    automaticallyEnableBiometricsAuthOnSignIn();
  }

  Future<void> disableBiometricsAuth() async {
    await _provider.put<bool>(StorageAccessKey.biometricsAuth, false);
  }

  void automaticallyEnableBiometricsAuthOnSignIn() {
    _provider.put<bool>(StorageAccessKey.biometricsAuthPreference, true);
  }

  void disableAutomaticallyEnablingBiometricsAuthOnSignIn() {
    _provider.put<bool>(StorageAccessKey.biometricsAuthPreference, false);
  }

  bool shouldAutomaticallyEnableBiometricsAuthOnSignIn() {
    final val = _provider.get<bool>(StorageAccessKey.biometricsAuthPreference);
    if (val == null) {
      automaticallyEnableBiometricsAuthOnSignIn();
    }
    return val ?? true;
  }

  bool isBiometricsAuthEnabled() {
    final isBiometricsEnabled = _provider.get<bool>(StorageAccessKey.biometricsAuth);
    if (isBiometricsEnabled == null) {
      disableBiometricsAuth();
    }
    return isBiometricsEnabled ?? false;
  }

  bool? isBiometricsSupportedOnDevice() {
    return _provider.get<bool>(StorageAccessKey.deviceBiometricEnabled);
  }

  void saveDeviceBiometricsSupportState({required bool value}) {
    _provider.put(StorageAccessKey.deviceBiometricEnabled, value);
  }

  List<BiometricType>? getAvailableBiometrics() {
    final data = _provider.get<String>(StorageAccessKey.availableBiometrics);
    if (data == null) return null;

    try {
      final decoded = jsonDecode(data) as List<dynamic>;
      return decoded
          .map(
            (e) => BiometricType.values.firstWhere(
              (type) => type.name == e,
              orElse: () => BiometricType.weak,
            ),
          )
          .toList();
    } catch (e) {
      log('Error parsing cached biometrics: $e');
      return null;
    }
  }

  void saveAvailableBiometrics(List<BiometricType> biometrics) {
    final encoded = jsonEncode(biometrics.map((e) => e.name).toList());
    _provider.put(StorageAccessKey.availableBiometrics, encoded);
  }

  // ==================== Preferences ====================

  String? getAppTheme() {
    return _provider.get<String>(StorageAccessKey.appTheme);
  }

  Future<void> setAppTheme(String theme) async {
    await _provider.put(StorageAccessKey.appTheme, theme);
  }

  String? getAppLocale() {
    return _provider.get<String>(StorageAccessKey.appLocale);
  }

  Future<void> setAppLocale(String locale) async {
    await _provider.put(StorageAccessKey.appLocale, locale);
  }

  void hideWalletBalance() {
    _provider.put<bool>(StorageAccessKey.walletBalanceVisibility, false);
  }

  void showWalletBalance() {
    _provider.put<bool>(StorageAccessKey.walletBalanceVisibility, true);
  }

  // ==================== Usage Data ====================

  bool hasCompletedOnboarding() {
    return _provider.get<bool>(StorageAccessKey.hasCompletedOnboarding) ?? false;
  }

  Future<void> setOnboardingCompleted() async {
    await _provider.put(StorageAccessKey.hasCompletedOnboarding, true);
  }

  // ==================== Clear Data ====================

  /// Clear all user-related data (for logout).
  /// Preserves device ID and FCM token.
  Future<void> clearUserData() async {
    await _provider.clear(
      [
        StorageAccessGroup.userData,
        StorageAccessGroup.authentication,
        StorageAccessGroup.encrypted,
      ],
      exclusionKeys: [
        StorageAccessKey.deviceId,
        StorageAccessKey.fcmToken,
      ],
    );
    log('Cleared all user data');
  }

  /// Clear all stored data.
  Future<void> clearAllData() async {
    await _provider.clear(
      null,
      exclusionKeys: [
        StorageAccessKey.deviceId,
        StorageAccessKey.fcmToken,
      ],
    );
    log('Cleared all data');
  }
}
