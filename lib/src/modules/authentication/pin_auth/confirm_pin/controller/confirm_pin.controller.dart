import 'dart:async' show Future, unawaited;
import 'dart:developer' show log;

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rovvo/src/data/data_sources/remote/exceptions/custom_exception.dart';
import 'package:rovvo/src/data/enums/enums.dart';
import 'package:rovvo/src/domain/mixins/mixins.dart';
import 'package:rovvo/src/domain/services/navigation/navigation.service.dart';
import 'package:rovvo/src/domain/utilities/typedefs.dart' show JSON;
import 'package:rovvo/src/modules/authentication/pin_auth/confirm_pin/presentation/widgets/pin_reset_outcome_modal.ui.dart'
    show showPinResetSuccessPage;
import 'package:rovvo/src/presentation/resources/strings.res.dart';
import 'package:rovvo/src/presentation/utility/flushbar/show_flushbar.helper.dart';

class ConfirmPinController extends GetxController with ViewStateMixin, UserDataMixin {
  late int index;
  late PinUpdateTypeEnum pinUpdateType;
  late String oldPin;

  final obscurePin = false.obs;
  final errorMessage = RxnString();
  final pin = ''.obs;

  @override
  void onInit() {
    final args = Get.arguments as JSON? ?? {};
    pinUpdateType = args['pinUpdateType'] as PinUpdateTypeEnum? ?? PinUpdateTypeEnum.setup;
    oldPin = args['oldPin'] as String? ?? '';
    super.onInit();
  }

  void updatePin(String val) {
    pin.value = val;
    if ((errorMessage.value?.isNotEmpty ?? false) && val.length < pinLength) {
      // Reset error when pin is being deleted to enable continue action
      errorMessage.value = null;
    }
  }

  Future<void> comparePinsForMatch(BuildContext context) async {
    if (oldPin != pin.value) {
      errorMessage.value = "PINs don't match. Try again.";
      return;
    }

    errorMessage.value = null;
    await createPin();
    return;
  }

  Future<void> createPin() async {
    try {
      errorMessage.value = null;

      viewState = ViewState.busy;

      if (pinUpdateType.isReset || pinUpdateType.isChange) {
        //Hit endpoint to reset pin here
      } else if (pinUpdateType.isSetup) {
        //Hit endpoint to setup pin here
      }

      await Future<void>.delayed(
        const Duration(seconds: 1),
      );

      if (pinUpdateType.isReset) {
        showPinResetSuccessPage();
      } else if (pinUpdateType.isChange) {
        // go back to dashbpard
        unawaited(
          navigationService.navigateToAndRemoveUntil(
            Routes.dashboard,
          ),
        );

        // show a toast
      } else {
        // pin setup
        // then go to welcome screen
        unawaited(
          navigationService.navigateToReplace(
            Routes.accountCreated,
          ),
        );
      }
    } on CustomException catch (e) {
      // if (e.exceptionType == ApiExceptionReason.alreadySetupSecurityPin) {
      //   unawaited(
      //     navigationService.navigateToAndRemoveUntil(
      //       Routes.signInViaPin,
      //     ),
      //   );
      // } else {

      if (e.isAlreadyHandled) return;

      showFlushBar(
        message: e.message,
      );
      // }
      viewState = ViewState.idle;
    } catch (e, s) {
      log(
        e.toString(),
        stackTrace: s,
      );
      viewState = ViewState.idle;
    } finally {
      viewState = ViewState.idle;
    }
  }
}
