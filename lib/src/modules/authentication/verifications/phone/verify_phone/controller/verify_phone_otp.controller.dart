import 'dart:async' show Future, Timer;

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rovvo/src/data/data_sources/remote/exceptions/custom_exception.dart';
import 'package:rovvo/src/data/enums/enums.dart';
import 'package:rovvo/src/domain/mixins/mixins.dart';
import 'package:rovvo/src/domain/services/services.dart';
import 'package:rovvo/src/domain/utilities/typedefs.dart' show JSON;
import 'package:rovvo/src/presentation/resources/strings.res.dart';
import 'package:rovvo/src/presentation/utility/flushbar/show_flushbar.helper.dart';

class VerifyPhoneOtpController extends GetxController with ViewStateMixin, UserDataMixin {
  late String phoneNumber;
  late TextEditingController otpController;
  late bool isAccountSetupFlow;
  Timer? _timer;
  final resendTimer = otpRetryInterval.obs;
  final hasError = false.obs;

  bool get otpTimedOut => resendTimer.value == 0;

  @override
  void onInit() {
    final args = Get.arguments as JSON? ?? {};
    phoneNumber = args['phoneNumber'] as String? ?? '';
    isAccountSetupFlow = args['isAccountSetupFlow'] as bool? ?? false;
    otpController = TextEditingController();
    super.onInit();
    startTimer();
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

  Future<void> verifyPhoneNumber() async {
    try {
      hasError.value = false;
      viewState = ViewState.busy;

      await Future<void>.delayed(
        const Duration(seconds: 1),
      );

      if (isAccountSetupFlow) {
        navigationService
            .nestedPush(
              'createAccount',
              Routes.setupPinAuth,
              arguments: {
                'pinUpdateType': PinUpdateTypeEnum.setup,
              },
            )
            ?.ignore();
      } else {}
    } on CustomException catch (_) {
      viewState = ViewState.idle;
      //clear pin
      otpController.clear();
    } finally {
      viewState = ViewState.idle;
    }
  }

  Future<void> resendOtpToEmail() async {
    try {
      viewState = ViewState.busy;

      await Future<void>.delayed(
        const Duration(seconds: 1),
      );

      updatePin('');
      startTimer();
    } on CustomException catch (e) {
      showFlushBar(
        message: e.message,
      );
    } finally {
      viewState = ViewState.idle;
    }
  }
}
