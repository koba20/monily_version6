import 'dart:async' show Future;

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rovvo/src/data/data_sources/remote/exceptions/custom_exception.dart';
import 'package:rovvo/src/data/enums/enums.dart';
import 'package:rovvo/src/domain/mixins/mixins.dart';
import 'package:rovvo/src/domain/repositories/auth/auth_repository.dart';
import 'package:rovvo/src/domain/services/services.dart';
import 'package:rovvo/src/domain/utilities/typedefs.dart' show JSON;
import 'package:rovvo/src/presentation/utility/flushbar/show_flushbar.helper.dart';

class EnterEmailAddressController extends GetxController with UserDataMixin, ViewStateMixin {
  late TextEditingController emailController;

  @override
  void onInit() {
    final args = Get.arguments as JSON? ?? {};
    emailController = TextEditingController(
      text: args['email'] as String? ?? userEmail,
    );
    super.onInit();
  }

  @override
  void onClose() {
    emailController.dispose();
    super.onClose();
  }

  Future<void> sendOtpToEmail() async {
    try {
      viewState = ViewState.busy;

      final sessionId = await authRepositoryProvider.forgotPassword(
        email: emailController.text.trim(),
      );

      navigationService
          .navigateTo(
            Routes.verifyEmailOtp,
            arguments: {
              'email': emailController.text.trim(),
              'useCase': VerifyEmailUseCaseEnum.resetPassword,
              'sessionId': sessionId,
            },
          )
          ?.ignore();
    } on CustomException catch (e) {
      showFlushBar(
        message: e.message,
      );
    } finally {
      viewState = ViewState.idle;
    }
  }

  void navigateToLogin() {
    navigationService.popUntil(
      Routes.login,
    );
  }
}
