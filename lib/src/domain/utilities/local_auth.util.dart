import 'dart:async' show Future;
import 'dart:developer' show log;

import 'package:flutter/services.dart' show PlatformException;
import 'package:local_auth/local_auth.dart';
import 'package:local_auth_android/local_auth_android.dart';
import 'package:local_auth_darwin/local_auth_darwin.dart';
import 'package:rovvo/src/data/data_sources/local/key_value_storage_service.dart';

/// This is the util class for local auth
class LocalAuthImpl {
  factory LocalAuthImpl() {
    return _instance;
  }
  LocalAuthImpl._privateConstructor();
  static final LocalAuthImpl _instance = LocalAuthImpl._privateConstructor();

  static final _localAuth = LocalAuthentication();

  static Future<bool> isBiometricsSupportedOnDevice() async {
    try {
      var deviceSupportsBiometrics = keyValueStorageService.isBiometricsSupportedOnDevice();

      if (deviceSupportsBiometrics == null) {
        // basically/typically, we only need to do [_localAuth.canCheckBiometrics]
        // but in cases where it's false, [_localAuth.isDeviceSupported()] will be the decider.
        // i.e if [_localAuth.canCheckBiometrics] returns true,
        // this method will return true immediately
        deviceSupportsBiometrics = await _localAuth.canCheckBiometrics || await _localAuth.isDeviceSupported();
        keyValueStorageService.saveDeviceBiometricsSupportState(value: deviceSupportsBiometrics);
      }

      return deviceSupportsBiometrics;
    } catch (e, s) {
      log(
        e.toString(),
        stackTrace: s,
      );
      return false;
    }
  }

  static Future<List<BiometricType>> getAvailableBiometrics() async {
    try {
      var availableBiometrics = keyValueStorageService.getAvailableBiometrics();

      if (availableBiometrics == null || availableBiometrics.isEmpty) {
        availableBiometrics = await _localAuth.getAvailableBiometrics();
        keyValueStorageService.saveAvailableBiometrics(availableBiometrics);
      }

      return availableBiometrics;
    } catch (e, s) {
      log(
        e.toString(),
        stackTrace: s,
      );
      return [];
    }
  }

  static Future<bool> authenticate({
    String? localizedReason,
    String? androidSignInTitle,
    String? cancelButtonText,
  }) async {
    try {
      final res = await _localAuth.authenticate(
        localizedReason: localizedReason ?? 'Verify your identity to sign in to Rovvo',
        authMessages: <AuthMessages>[
          AndroidAuthMessages(
            signInTitle: androidSignInTitle ?? 'Sign in',
            signInHint: '',
          ),
          IOSAuthMessages(
            cancelButton: cancelButtonText ?? 'No thanks',
          ),
        ],
        biometricOnly: true,
        persistAcrossBackgrounding: true,
      );

      return res;
    } on PlatformException catch (e, s) {
      log(
        e.toString(),
        stackTrace: s,
      );

      return false;
    } catch (e, s) {
      log(
        e.toString(),
        stackTrace: s,
      );
      return false;
    }
  }
}
