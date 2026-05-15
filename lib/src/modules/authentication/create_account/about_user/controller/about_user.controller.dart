import 'dart:async' show Future;
import 'dart:developer' show log;

import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:get/get.dart';
import 'package:rovvo/src/data/data_sources/remote/exceptions/custom_exception.dart';
import 'package:rovvo/src/data/dtos/dto.dart';
import 'package:rovvo/src/data/enums/enums.dart';
import 'package:rovvo/src/domain/mixins/mixins.dart';
import 'package:rovvo/src/domain/repositories/auth/auth_repository.dart';
import 'package:rovvo/src/domain/services/navigation/navigation.service.dart';
import 'package:rovvo/src/domain/utilities/typedefs.dart' show JSON;
import 'package:rovvo/src/presentation/utility/flushbar/show_flushbar.helper.dart';
import 'package:rovvo/src/presentation/utility/ui_helpers.utils.dart';

class AboutUserController extends GetxController with UserDataMixin, ViewStateMixin {
  late GlobalKey<FormBuilderState> aboutUserFormKey;
  late TextEditingController firstNameController;
  late TextEditingController middleNameController;
  late TextEditingController emailController;
  late TextEditingController passwordController;
  late TextEditingController lastNameController;
  late TextEditingController dateOfBirthController;
  late FocusNode lastNameFocus;
  late FocusNode emailFocus;
  late FocusNode passwordFocus;
  late FocusNode middleNameFocus;
  late Country selectedCountry;

  final emailFieldError = RxnString();
  final gender = const AcceptableValue().obs;

  @override
  void onInit() {
    final args = Get.arguments as JSON? ?? {};
    selectedCountry = args['selectedCountry'] as Country? ?? nigerianDummyCountry;
    initializeTextFields(args);
    aboutUserFormKey = GlobalKey<FormBuilderState>(
      debugLabel: 'About user',
    );
    super.onInit();
  }

  @override
  void onClose() {
    lastNameFocus.dispose();
    emailFocus.dispose();
    passwordFocus.dispose();
    lastNameController.dispose();
    firstNameController.dispose();
    middleNameController.dispose();
    middleNameFocus.dispose();
    dateOfBirthController.dispose();
    passwordController.dispose();
    super.onClose();
  }

  //Enable and disable button logic
  bool get isButtonDisabled =>
      gender.value.isEmpty ||
      firstNameController.text.trim().isEmpty ||
      lastNameController.text.trim().isEmpty ||
      emailController.text.trim().isEmpty ||
      !emailController.text.trim().isEmail ||
      passwordController.text.trim().isEmpty ||
      !passwordValidator.hasMatch(passwordController.text) ||
      dateOfBirthController.text.trim().isEmpty;

  void initializeTextFields(JSON args) {
    firstNameController = TextEditingController(
      text: args['firstName'] as String? ?? currentUser.firstName?.capitalize,
    );
    middleNameController = TextEditingController(
      text: args['middleName'] as String? ?? currentUser.middleName?.capitalize,
    );
    emailController = TextEditingController(
      text: args['email'] as String? ?? currentUser.email?.capitalize,
    );
    lastNameController = TextEditingController(
      text: args['lastName'] as String? ?? currentUser.lastName?.capitalize,
    );
    dateOfBirthController = TextEditingController(
      text: args['dateOfBirth'] as String? ?? currentUser.dateOfBirth,
    );
    passwordController = TextEditingController(
      text: args['password'] as String?,
    );
    gender.value = AcceptableValue(
      displayName: currentUser.gender?.toLowerCase() ?? '',
      value: currentUser.gender,
    );

    lastNameFocus = FocusNode();
    middleNameFocus = FocusNode();
    emailFocus = FocusNode();
    passwordFocus = FocusNode();
  }

  Future<void> createAccount() async {
    try {
      // Validate form
      aboutUserFormKey.currentState?.save();
      if (!(aboutUserFormKey.currentState?.validate() ?? false)) {
        return;
      }

      viewState = ViewState.busy;

      final registerDto = RegisterRequestDto(
        firstName: firstNameController.text.trim(),
        lastName: lastNameController.text.trim(),
        gender: gender.value.value?.toLowerCase() ?? '',
        email: emailController.text.trim(),
        password: passwordController.text,
        dateOfBirth: dateOfBirthController.text.trim(),
        country: selectedCountry.name,
        countryIsoCode: selectedCountry.code,
      );

      final sessionID = await authRepositoryProvider.register(request: registerDto);

      // go to verify email page
      navigateToVerifyEmailPage(
        registerDto,
        sessionId: sessionID,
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
    } catch (e, s) {
      log(
        e.toString(),
        stackTrace: s,
      );
    } finally {
      viewState = ViewState.idle;
    }
  }

  void navigateToVerifyEmailPage(
    RegisterRequestDto registerDto, {
    required String? sessionId,
  }) {
    navigationService.nestedPush(
      'createAccount',
      Routes.verifyEmailOtp,
      arguments: {
        'useCase': VerifyEmailUseCaseEnum.accountSetup,
        'registerDto': registerDto,
        'sessionId': sessionId,
      },
    );
  }
}
