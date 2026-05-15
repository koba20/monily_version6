import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show FilteringTextInputFormatter;
import 'package:form_builder_validators/form_builder_validators.dart' show FormBuilderValidators;
import 'package:get/get.dart';
import 'package:rovvo/src/domain/input_formatters/formatters.dart';
import 'package:rovvo/src/domain/input_formatters/trim_input.formatter.dart';
import 'package:rovvo/src/modules/authentication/login/controller/login.controller.dart';
import 'package:rovvo/src/presentation/resources/res.dart';
import 'package:rovvo/src/presentation/utility/ui_helpers.utils.dart';
import 'package:rovvo/src/presentation/widgets.dart';

class LoginFormUi extends GetView<LoginController> {
  const LoginFormUi({super.key});

  @override
  LoginController get controller => Get.put(LoginController());

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => removePrimaryFocusFromUiElement(context),
      child: Form(
        key: controller.loginFormKey,
        child: AutofillGroup(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AppSlideInRight(
                key: const Key('login_email_field'),
                child: TextFieldUi(
                  labelText: 'Email Address',
                  hintText: 'e.g. john.doe@gmail.com',
                  autofocus: true,
                  nextFocus: controller.passwordFocus,
                  controller: controller.emailController,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                  inputFormatters: [
                    TrimInputFormatter(),
                    LowerCaseInputFormatter(),
                    FilteringTextInputFormatter.allow(
                      RegExp(emailRegEx),
                    ),
                  ],
                  autofillHints: const [
                    AutofillHints.email,
                  ],
                  validator: FormBuilderValidators.compose(
                    [
                      FormBuilderValidators.required(
                        errorText: 'Email address is required',
                      ),
                      FormBuilderValidators.email(
                        errorText: 'Invalid email address format',
                      ),
                    ],
                  ),
                ),
              ),
              const Gap(16),
              AppSlideInRight(
                key: const Key('login_password_field'),
                child: PasswordFieldUi(
                  usePasswordValidator: false,
                  controller: controller.passwordController,
                  focusNode: controller.passwordFocus,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  textInputAction: TextInputAction.done,
                  isFromLogin: true,
                  onEditingComplete: controller.validateCredentials,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
