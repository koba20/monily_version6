import 'dart:async' show unawaited;
import 'dart:developer' show log;

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rovvo/src/data/data_sources/remote/exceptions/custom_exception.dart';
import 'package:rovvo/src/data/enums/enums.dart';
import 'package:rovvo/src/domain/mixins/mixins.dart';
import 'package:rovvo/src/domain/services/services.dart';
import 'package:rovvo/src/modules/dashboard/profile/delete_account/presentation/widgets/password_confirmation_modal.ui.dart';
import 'package:rovvo/src/presentation/resources/res.dart';
import 'package:rovvo/src/presentation/utility/flushbar/show_flushbar.helper.dart';

class DeleteAccountController extends GetxController with ViewStateMixin {
  late TextEditingController otherReasonController;
  late TextEditingController passwordController;
  late FocusNode otherReasonFocus;
  late FocusNode passwordFocus;

  final selectedReason = Rxn<DeletionReason>();

  static const int minOtherReasonLength = 10;

  @override
  void onInit() {
    otherReasonController = TextEditingController();
    passwordController = TextEditingController();
    otherReasonFocus = FocusNode();
    passwordFocus = FocusNode();
    super.onInit();
  }

  @override
  void onClose() {
    otherReasonController.dispose();
    passwordController.dispose();
    otherReasonFocus.dispose();
    passwordFocus.dispose();
    super.onClose();
  }

  bool get isOtherSelected => selectedReason.value == DeletionReason.other;

  bool get isOtherReasonValid => otherReasonController.text.trim().length >= minOtherReasonLength;

  bool get isContinueEnabled {
    if (selectedReason.value == null) return false;
    if (isOtherSelected) return isOtherReasonValid;
    return true;
  }

  void selectReason(DeletionReason reason) {
    selectedReason.value = reason;
    if (reason == DeletionReason.other) {
      Future<void>.delayed(
        AppDurations.xFast,
        otherReasonFocus.requestFocus,
      );
    } else {
      otherReasonController.clear();
    }
  }

  String get effectiveReason {
    if (isOtherSelected) {
      return otherReasonController.text.trim();
    }
    return selectedReason.value?.label ?? '';
  }

  void finalizeDeletion() {
    passwordController.clear();
    showPasswordConfirmationModal(
      onConfirm: deleteAccount,
      passwordController: passwordController,
      passwordFocus: passwordFocus,
    );
  }

  Future<void> deleteAccount() async {
    navigationService.goBack(); // Close modal first

    try {
      viewState = ViewState.busy;

      // TODO(dev): Implement API call to delete account
      // final reason = effectiveReason;
      // final password = passwordController.text;
      await Future<void>.delayed(const Duration(seconds: 2));

      unawaited(
        navigationService.navigateToAndRemoveUntil(
          Routes.onboarding,
        ),
      );
    } on CustomException catch (e, s) {
      log(
        e.message,
        stackTrace: s,
      );
      if (e.isAlreadyHandled) return;
      showFlushBar(
        message: e.message,
      );
    } finally {
      viewState = ViewState.idle;
    }
  }
}
