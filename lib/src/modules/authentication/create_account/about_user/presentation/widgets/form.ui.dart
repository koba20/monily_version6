import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show FilteringTextInputFormatter, LengthLimitingTextInputFormatter;
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart' show FormBuilderValidators;
import 'package:get/get.dart';
import 'package:rovvo/src/data/data_sources/local/listeners/user.listener.dart';
import 'package:rovvo/src/domain/input_formatters/formatters.dart';
import 'package:rovvo/src/domain/input_formatters/trim_input.formatter.dart';
import 'package:rovvo/src/modules/authentication/create_account/about_user/controller/about_user.controller.dart';
import 'package:rovvo/src/presentation/resources/res.dart';
import 'package:rovvo/src/presentation/utility/ui_helpers.utils.dart';
import 'package:rovvo/src/presentation/widgets.dart';

class AboutUserFormUi extends GetView<AboutUserController> {
  const AboutUserFormUi({super.key});

  @override
  AboutUserController get controller => Get.put(AboutUserController());

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => removePrimaryFocusFromUiElement(context),
      child: FormBuilder(
        key: controller.aboutUserFormKey,
        child: AutofillGroup(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFieldUi(
                labelText: 'First name',
                hintText: 'e.g John',
                autofocus: true,
                nextFocus: controller.lastNameFocus,
                textInputAction: TextInputAction.next,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                controller: controller.firstNameController,
                keyboardType: TextInputType.name,
                autofillHints: const [
                  AutofillHints.givenName,
                ],
                helperText:
                    'Please ensure your first name matches the one on your legal documents for the best experience',
                inputFormatters: [
                  NameInputFormatter(),
                  LengthLimitingTextInputFormatter(30),
                ],
                validator: FormBuilderValidators.compose(
                  [
                    FormBuilderValidators.required(
                      errorText: 'First name is required',
                    ),
                    FormBuilderValidators.match(
                      RegExp(nameInputValidationRegEx, unicode: true),
                      errorText: 'Invalid first name',
                      checkNullOrEmpty: false,
                    ),
                  ],
                ),
              ),
              const Gap(12),
              TextFieldUi(
                labelText: 'Last name',
                hintText: 'e.g Doe',
                focusNode: controller.lastNameFocus,
                nextFocus: controller.emailFocus,
                controller: controller.lastNameController,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                keyboardType: TextInputType.name,
                helperText:
                    'Please ensure your last name matches the one on your legal documents for the best experience',
                autofillHints: const [
                  AutofillHints.familyName,
                ],
                inputFormatters: [
                  NameInputFormatter(),
                  LengthLimitingTextInputFormatter(30),
                ],
                validator: FormBuilderValidators.compose(
                  [
                    FormBuilderValidators.required(
                      errorText: 'Last name is required',
                    ),
                    FormBuilderValidators.match(
                      RegExp(nameInputValidationRegEx, unicode: true),
                      errorText: 'Invalid last name',
                      checkNullOrEmpty: false,
                    ),
                  ],
                ),
              ),
              const Gap(12),
              TextFieldUi(
                labelText: 'Email Address',
                hintText: 'e.g. john.doe@gmail.com',
                focusNode: controller.emailFocus,
                controller: controller.emailController,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
                autovalidateMode: AutovalidateMode.onUserInteraction,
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
                onChanged: (_) {
                  controller.emailFieldError.value = null;
                },
                validator: FormBuilderValidators.compose(
                  [
                    FormBuilderValidators.required(
                      errorText: 'Email address is required',
                    ),
                    FormBuilderValidators.email(
                      errorText: 'Invalid email address format',
                    ),
                    (_) {
                      return controller.emailFieldError.value;
                    },
                  ],
                ),
              ),
              const Gap(12),
              PasswordFieldUi(
                key: const ObjectKey('new_password'),
                name: 'newPassword',
                labelText: 'Password',
                hintText: 'Enter your password here',
                controller: controller.passwordController,
                focusNode: controller.passwordFocus,
                textInputAction: TextInputAction.next,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                validator: FormBuilderValidators.compose([
                  FormBuilderValidators.required(
                    errorText: 'Password is required',
                  ),
                ]),
              ),
              const Gap(12),
              UserListener(
                builder: (currentUser, _) {
                  return GenderFieldUi(
                    gender: controller.gender.value,
                    showOthersOption: currentUser.isSouthAfrican,
                    onChanged: (val) {
                      controller.gender.value = val;
                    },
                  );
                },
              ),
              const Gap(12),
              DatePickerFieldUi(
                useOnlyDatePicker: true,
                isRequired: true,
                dateOfBirthController: controller.dateOfBirthController,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
