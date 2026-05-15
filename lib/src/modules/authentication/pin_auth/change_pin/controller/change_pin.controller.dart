import 'dart:developer' show log;

import 'package:get/get.dart';
import 'package:rovvo/src/data/data_sources/remote/exceptions/custom_exception.dart';
import 'package:rovvo/src/data/enums/enums.dart';
import 'package:rovvo/src/domain/mixins/mixins.dart';
import 'package:rovvo/src/domain/services/services.dart';

class ChangePinController extends GetxController with UserDataMixin, ViewStateMixin {
  final pin = ''.obs;
  final errorMessage = RxnString();

  void updatePin(String val) {
    pin.value = val;
    return;
  }

  Future<void> validateCurrentPin() async {
    try {
      errorMessage.value = null;

      viewState = ViewState.busy;

      // //Hit endpoint to validate pin here
      // await accountRepositoryProvider.validateSecurityPin(
      //   pin: pin.value,
      // );

      await Future<void>.delayed(const Duration(seconds: 1));

      navigateToCreatePin();
    } on CustomException catch (e, s) {
      updatePin('');
      // if (e.exceptionType == ApiExceptionReason.invalidPin) {
      //   errorMessage.value = e.meta ?? e.message;
      // }
      viewState = ViewState.idle;
      log(
        e.toString(),
        stackTrace: s,
      );
    } catch (e, s) {
      updatePin('');
      log(
        e.toString(),
        stackTrace: s,
      );
      viewState = ViewState.idle;
    } finally {
      viewState = ViewState.idle;
    }
  }

  void navigateToCreatePin() {
    final args = {
      'oldPin': pin.value,
      'pinUpdateType': PinUpdateTypeEnum.change,
    };

    navigationService.navigateTo(
      Routes.setupPinAuth,
      arguments: args,
    );
  }
}
