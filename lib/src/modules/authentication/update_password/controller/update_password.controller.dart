import 'dart:async' show Future;

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rovvo/src/data/data_sources/remote/exceptions/custom_exception.dart';
import 'package:rovvo/src/data/dtos/dto.dart';
import 'package:rovvo/src/data/enums/enums.dart';
import 'package:rovvo/src/domain/mixins/mixins.dart';
import 'package:rovvo/src/domain/repositories/auth/auth_repository.dart';
import 'package:rovvo/src/domain/services/services.dart';
import 'package:rovvo/src/domain/utilities/typedefs.dart' show JSON;
import 'package:rovvo/src/modules/authentication/update_password/presentation/widgets/outcome.ui.dart';
import 'package:rovvo/src/presentation/utility/flushbar/show_flushbar.helper.dart';
import 'package:rovvo/src/presentation/utility/ui_helpers.utils.dart';

class UpdatePasswordController extends GetxController with ViewStateMixin, UserDataMixin {
  late GlobalKey<FormState> updatePasswordFormKey;
  late TextEditingController newPasswordController;
  late TextEditingController confirmNewPasswordController;
  late TextEditingController currentPasswordController;
  late FocusNode newPasswordFocusNode;
  late FocusNode confirmNewPasswordFocusNode;
  late FocusNode currentPasswordFocusNode;
  late String sessionId;
  late String email;
  late PasswordUpdateTypeEnum passwordUpdateType;

  final currentPasswordFieldError = RxnString();

  @override
  void onInit() {
    final args = Get.arguments as JSON? ?? {};
    email = args['email'] as String? ?? currentUser.email ?? '';
    sessionId = args['sessionId'] as String? ?? '';
    passwordUpdateType = args['passwordUpdateType'] as PasswordUpdateTypeEnum? ?? PasswordUpdateTypeEnum.setup;
    updatePasswordFormKey = GlobalKey<FormState>(debugLabel: 'update password');
    newPasswordController = TextEditingController();
    confirmNewPasswordController = TextEditingController();
    currentPasswordController = TextEditingController();
    newPasswordFocusNode = FocusNode();
    confirmNewPasswordFocusNode = FocusNode();
    currentPasswordFocusNode = FocusNode();

    super.onInit();
  }

  @override
  void onClose() {
    newPasswordController.dispose();
    confirmNewPasswordController.dispose();
    currentPasswordController.dispose();
    newPasswordFocusNode.dispose();
    confirmNewPasswordFocusNode.dispose();
    currentPasswordFocusNode.dispose();
    super.onClose();
  }

  //Enable and disable button logic
  bool get isButtonDisabled =>
      (passwordUpdateType.isChange && currentPasswordController.text.isEmpty) ||
      newPasswordController.text.isEmpty ||
      !passwordValidator.hasMatch(newPasswordController.text) ||
      newPasswordController.text != confirmNewPasswordController.text ||
      newPasswordController.text == currentPasswordController.text;

  Future<void> updatePassword() async {
    try {
      //Validate form
      updatePasswordFormKey.currentState?.save();
      if (!(updatePasswordFormKey.currentState?.validate() ?? false)) {
        return;
      }

      viewState = ViewState.busy;

      if (passwordUpdateType.isChange) {
        await authRepositoryProvider.changePassword(
          request: ChangePasswordRequestDto(
            currentPassword: currentPasswordController.text.trim(),
            newPassword: newPasswordController.text.trim(),
          ),
        );
      } else if (passwordUpdateType.isReset) {
        await authRepositoryProvider.resetPassword(
          request: ResetPasswordRequestDto(
            email: email,
            password: newPasswordController.text.trim(),
            resetSessionId: sessionId,
          ),
        );
      }

      showOutcomePage();

      viewState = ViewState.idle;
    } on CustomException catch (e) {
      showFlushBar(
        message: e.message,
      );
      viewState = ViewState.idle;
    } finally {
      viewState = ViewState.idle;
    }
  }

  void showOutcomePage() {
    navigationService.openBottomSheet<void>(
      PasswordUpdatedOutcomeUi(
        passwordUpdateType: passwordUpdateType,
      ),
      routeName: Routes.updatePasswordOutcome,
    );
  }
}
