import 'dart:async' show Future;
import 'dart:developer' show log;

import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show TextInput;
import 'package:get/get.dart';
import 'package:rovvo/src/data/data_sources/remote/exceptions/custom_exception.dart';
import 'package:rovvo/src/data/enums/enums.dart';
import 'package:rovvo/src/domain/mixins/mixins.dart';
import 'package:rovvo/src/domain/repositories/auth/auth_repository.dart';
import 'package:rovvo/src/domain/services/services.dart';
import 'package:rovvo/src/presentation/utility/flushbar/show_flushbar.helper.dart';

class LoginController extends GetxController with UserDataMixin, ViewStateMixin {
  late GlobalKey<FormState> loginFormKey;
  late FocusNode passwordFocus;
  late TextEditingController emailController;
  late TextEditingController passwordController;

  @override
  void onInit() {
    final args = Get.arguments as Map<String, dynamic>? ?? {};
    final email = args['email'] as String? ?? '';

    emailController = TextEditingController(
      text: email.isEmpty ? (kDebugMode ? 'seundavid56@gmail.com' : null) : email,
    );
    passwordController = TextEditingController(
      text: kDebugMode ? 'Password123!@#' : null,
    );

    loginFormKey = GlobalKey<FormState>(debugLabel: 'Login');
    passwordFocus = FocusNode();

    super.onInit();
  }

  @override
  void onClose() {
    passwordFocus.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }

  //Enable and disable button logic
  bool get isButtonDisabled =>
      emailController.text.isEmpty || !emailController.text.isEmail || passwordController.text.isEmpty;

  Future<void> validateCredentials({
    bool automaticallyReinstateAccount = false,
  }) async {
    try {
      // Validate form
      loginFormKey.currentState?.save();
      if (!(loginFormKey.currentState?.validate() ?? false)) {
        return;
      }

      viewState = ViewState.busy;

      // final password = EncryptionHelper.encryptPayload(
      //   passwordController.text.trim(),
      //   useClientSecret: true,
      // );

      await authRepositoryProvider.login(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
        // automaticallyReinstateAccount: automaticallyReinstateAccount,
      );

      TextInput.finishAutofillContext();

      navigationService
          .navigateToAndRemoveUntil(
            Routes.dashboard,
          )
          .ignore();

      // TODO(Nino): add drop off resumption flows for phone/pin setup
    } on CustomException catch (e, s) {
      log(
        e.message,
        stackTrace: s,
      );
      showFlushBar(message: e.message);
      navigationService
          .navigateToAndRemoveUntil(
            Routes.dashboard,
          )
          .ignore();
    } finally {
      viewState = ViewState.idle;
    }
  }

  void startForgotPasswordFlow() {
    navigationService.navigateTo(
      Routes.forgotPasswordInit,
      arguments: emailController.text.isNotEmpty && emailController.text.isEmail
          ? {
              'email': emailController.text,
            }
          : null,
    );
  }

  void navigateToSignUp() {
    navigationService.navigateToReplace(
      Routes.signUp,
    );
  }
}
