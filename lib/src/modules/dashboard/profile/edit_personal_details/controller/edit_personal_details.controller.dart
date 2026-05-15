import 'dart:async' show Future;
import 'dart:developer' show log;

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rovvo/src/data/data_sources/remote/exceptions/custom_exception.dart';
import 'package:rovvo/src/data/enums/enums.dart';
import 'package:rovvo/src/domain/mixins/mixins.dart';
import 'package:rovvo/src/domain/services/services.dart';

class EditPersonalDetailsController extends GetxController with UserDataMixin, ViewStateMixin {
  late GlobalKey<FormState> formKey;
  late TextEditingController firstNameController;
  late TextEditingController lastNameController;
  late TextEditingController emailController;
  late TextEditingController phoneController;

  late FocusNode lastNameFocus;
  late FocusNode emailFocus;
  late FocusNode phoneFocus;

  @override
  void onInit() {
    formKey = GlobalKey<FormState>(debugLabel: 'EditPersonalDetails');

    // Initialize with current user data
    firstNameController = TextEditingController(text: currentUser.firstName ?? '');
    lastNameController = TextEditingController(text: currentUser.lastName ?? '');
    emailController = TextEditingController(text: currentUser.email ?? '');
    phoneController = TextEditingController(text: currentUser.phone ?? '');

    lastNameFocus = FocusNode();
    emailFocus = FocusNode();
    phoneFocus = FocusNode();

    super.onInit();
  }

  @override
  void onClose() {
    firstNameController.dispose();
    lastNameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    lastNameFocus.dispose();
    emailFocus.dispose();
    phoneFocus.dispose();
    super.onClose();
  }

  bool get isButtonDisabled => firstNameController.text.trim().isEmpty || lastNameController.text.trim().isEmpty;

  Future<void> saveChanges() async {
    try {
      formKey.currentState?.save();
      if (!(formKey.currentState?.validate() ?? false)) {
        return;
      }

      viewState = ViewState.busy;

      // TODO(dev): Implement API call to update personal details
      await Future<void>.delayed(const Duration(seconds: 1));

      navigationService.goBack();
    } on CustomException catch (e, s) {
      log(
        e.message,
        stackTrace: s,
      );
    } finally {
      viewState = ViewState.idle;
    }
  }
}
