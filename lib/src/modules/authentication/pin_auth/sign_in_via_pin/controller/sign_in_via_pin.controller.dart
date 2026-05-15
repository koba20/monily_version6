import 'dart:async' show Future, unawaited;
import 'dart:developer' show log;

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:local_auth/local_auth.dart' show BiometricType;
import 'package:rovvo/src/data/data_sources/local/key_value_storage_service.dart';
import 'package:rovvo/src/data/data_sources/remote/exceptions/custom_exception.dart';
import 'package:rovvo/src/data/enums/enums.dart';
import 'package:rovvo/src/domain/mixins/mixins.dart';
import 'package:rovvo/src/domain/services/services.dart';
import 'package:rovvo/src/domain/utilities/local_auth.util.dart';
import 'package:rovvo/src/presentation/resources/strings.res.dart';
import 'package:rovvo/src/presentation/utility/flushbar/show_flushbar.helper.dart';

class SignInViaPinController extends GetxController with ViewStateMixin, UserDataMixin {
  late bool isAuthTransactionsFlow;
  late bool isResumeSessionFlow;

  final errorMessage = RxnString();
  final pin = ''.obs;
  final isBiometricsAvailable = false.obs;
  final availableBiometricsIsFaceId = false.obs;

  bool get mounted => Routes.signInViaPin == navigationService.currentRoute;

  @override
  void onInit() {
    super.onInit();
    _initBiometrics();
  }

  Future<void> _initBiometrics() async {
    // Check if user has enabled biometrics auth AND device supports it
    final userEnabledBiometrics = keyValueStorageService.isBiometricsAuthEnabled();
    if (!userEnabledBiometrics) return;

    final deviceSupports = await LocalAuthImpl.isBiometricsSupportedOnDevice();
    if (!deviceSupports) return;

    final availableBiometrics = await LocalAuthImpl.getAvailableBiometrics();
    if (availableBiometrics.isEmpty) return;

    isBiometricsAvailable.value = true;
    availableBiometricsIsFaceId.value = availableBiometrics.contains(BiometricType.face);

    // Auto-trigger biometrics for page flows (not for transaction authorization modal)

    if (isAuthTransactionsFlow) {
      // TODO(nino): implement this flow later
    } else if (mounted) {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        unawaited(signIn(isBiometricsAuthFlow: true));
      });
    }
  }

  void updatePin(String val) {
    pin.value = val;
    if ((errorMessage.value?.isNotEmpty ?? false) && val.length < pinLength) {
      errorMessage.value = null;
    }
  }

  Future<void> signIn({
    bool isBiometricsAuthFlow = false,
  }) async {
    if (viewState.isBusy) {
      return;
    }

    try {
      errorMessage.value = null;

      viewState = ViewState.busy;

      if (isBiometricsAuthFlow) {
        //attempt to authenticate using biometrics
        final biometricsAuthPassed = await LocalAuthImpl.authenticate();

        //if biometrics auth fails, do nothing
        if (!biometricsAuthPassed) {
          return;
        }

        viewState = ViewState.busy;
      } else {
        // TODO(dev): Implement API call to verify PIN
      }

      await Future<void>.delayed(const Duration(seconds: 1));

      // Navigate to dashboard on success
      unawaited(
        navigationService.navigateToAndRemoveUntil(Routes.dashboard),
      );
    } on CustomException catch (e) {
      errorMessage.value = e.message;
      if (e.isAlreadyHandled) return;

      showFlushBar(message: e.message);
    } catch (e, s) {
      errorMessage.value = 'Incorrect PIN. Try again';
      log(e.toString(), stackTrace: s);
    } finally {
      viewState = ViewState.idle;
    }
  }

  void forgotPin() {
    navigationService.navigateTo(
      Routes.verifyEmailOtp,
      arguments: {
        'useCase': VerifyEmailUseCaseEnum.resetPin,
      },
    );
  }

  Future<void> signOut() async {
    await keyValueStorageService.clearUserData();
    unawaited(
      navigationService.navigateToAndRemoveUntil(
        Routes.onboarding,
      ),
    );
  }
}
