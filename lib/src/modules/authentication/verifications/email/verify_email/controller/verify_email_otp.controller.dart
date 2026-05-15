import 'dart:async' show Future, Timer;

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rovvo/src/data/data_sources/local/key_value_storage_service.dart';
import 'package:rovvo/src/data/data_sources/remote/exceptions/custom_exception.dart';
import 'package:rovvo/src/data/dtos/dto.dart';
import 'package:rovvo/src/data/enums/enums.dart';
import 'package:rovvo/src/domain/mixins/mixins.dart';
import 'package:rovvo/src/domain/repositories/auth/auth_repository.dart';
import 'package:rovvo/src/domain/services/services.dart';
import 'package:rovvo/src/domain/utilities/typedefs.dart' show JSON;
import 'package:rovvo/src/presentation/resources/strings.res.dart';
import 'package:rovvo/src/presentation/utility/flushbar/show_flushbar.helper.dart';

class VerifyEmailOtpController extends GetxController with ViewStateMixin, UserDataMixin {
  late String email;
  late TextEditingController otpController;
  late String sessionId;
  late VerifyEmailUseCaseEnum useCase;
  RegisterRequestDto? registerDto;

  Timer? _timer;
  final resendTimer = otpRetryInterval.obs;
  final hasError = false.obs;

  bool get otpTimedOut => resendTimer.value == 0;

  @override
  void onInit() {
    final args = Get.arguments as JSON? ?? {};
    registerDto = args['registerDto'] as RegisterRequestDto?;
    email = registerDto?.email ?? args['email'] as String? ?? '';
    useCase = args['useCase'] as VerifyEmailUseCaseEnum? ?? VerifyEmailUseCaseEnum.accountSetup;
    sessionId = args['sessionId'] as String? ?? '';
    otpController = TextEditingController();
    super.onInit();
  }

  @override
  void onReady() {
    if (useCase.isResetPin) {
      resendOtpToEmail();
    } else {
      startTimer();
    }
    super.onReady();
  }

  @override
  void onClose() {
    otpController.dispose();
    _timer?.cancel();
    _timer = null;
    super.onClose();
  }

  void startTimer() {
    //Reset timer
    if (resendTimer.value != otpRetryInterval) {
      resendTimer.value = otpRetryInterval;
    }

    //Countdown
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (resendTimer.value > 0) {
        resendTimer.value--;
      } else {
        //Stop countdownn if sec = 0
        _timer?.cancel();
      }
    });
  }

  void updatePin(String val) {
    otpController.value = TextEditingValue(
      text: val,
    );
  }

  Future<void> verifyEmail() async {
    try {
      hasError.value = false;

      viewState = ViewState.busy;

      if (useCase.isAccountSetup) {
        final tokenResp = await authRepositoryProvider.verifyRegistration(
          email: email,
          token: otpController.text.trim(),
          sessionId: sessionId,
        );

        await keyValueStorageService.saveAuthToken(tokenResp);

        authRepositoryProvider.getProfile().ignore();
      } else if (useCase.isResetPassword) {
        await authRepositoryProvider.verifyForgotPasswordOtp(
          email: email,
          token: otpController.text.trim(),
          sessionId: sessionId,
        );
      }

      // Verification successful, navigate to next page based on use case
      if (useCase.isAccountSetup) {
        navigationService
            .nestedPush(
              'createAccount',
              Routes.enterPhone,
              arguments: {
                'isAccountSetupFlow': true,
              },
            )
            ?.ignore();
      } else if (useCase.isResetPassword) {
        navigationService
            .navigateToReplace(
              Routes.updatePassword,
              arguments: {
                'email': email,
                'passwordUpdateType': PasswordUpdateTypeEnum.reset,
                'sessionId': sessionId,
              },
            )
            .ignore();
      }
      if (useCase.isResetPin) {
        navigationService
            .navigateToReplace(
              Routes.setupPinAuth,
              arguments: {
                'pinUpdateType': PinUpdateTypeEnum.reset,
              },
            )
            .ignore();
      }
    } on CustomException catch (e) {
      viewState = ViewState.idle;
      //clear pin
      otpController.clear();
      hasError.value = true;
      showFlushBar(
        message: e.message,
      );
    } finally {
      viewState = ViewState.idle;
    }
  }

  Future<void> resendOtpToEmail() async {
    try {
      viewState = ViewState.busy;

      if (useCase.isAccountSetup) {
        await authRepositoryProvider.resendRegistrationOtp(
          email: email,
          sessionId: sessionId,
        );
      } else if (useCase.isResetPassword) {
        final newSessionId = await authRepositoryProvider.forgotPassword(
          email: email,
        );

        if (newSessionId != null) {
          sessionId = newSessionId;
        }
      }

      updatePin('');
      startTimer();

      showToast(
        'Verification code resent!',
        alertType: AlertType.success,
      );
    } on CustomException catch (e) {
      showFlushBar(
        message: e.message,
      );
    } finally {
      viewState = ViewState.idle;
    }
  }
}
