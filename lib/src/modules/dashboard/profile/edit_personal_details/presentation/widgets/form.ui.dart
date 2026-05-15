import 'package:flutter/material.dart';
import 'package:form_builder_validators/form_builder_validators.dart' show FormBuilderValidators;
import 'package:get/get.dart';
import 'package:rovvo/src/domain/input_formatters/formatters.dart';
import 'package:rovvo/src/domain/input_formatters/trim_input.formatter.dart';
import 'package:rovvo/src/modules/dashboard/profile/edit_personal_details/controller/edit_personal_details.controller.dart';
import 'package:rovvo/src/presentation/utility/ui_helpers.utils.dart';
import 'package:rovvo/src/presentation/widgets.dart';

class EditPersonalDetailsFormUi extends GetView<EditPersonalDetailsController> {
  const EditPersonalDetailsFormUi({super.key});

  @override
  EditPersonalDetailsController get controller => Get.find<EditPersonalDetailsController>();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => removePrimaryFocusFromUiElement(context),
      child: Form(
        key: controller.formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextFieldUi(
              labelText: 'First name',
              hintText: 'e.g. John',
              autofocus: true,
              nextFocus: controller.lastNameFocus,
              controller: controller.firstNameController,
              keyboardType: TextInputType.name,
              textInputAction: TextInputAction.next,
              textCapitalization: TextCapitalization.words,
              inputFormatters: [
                TrimInputFormatter(),
                NameInputFormatter(),
              ],
              validator: FormBuilderValidators.compose([
                FormBuilderValidators.required(
                  errorText: 'First name is required',
                ),
              ]),
            ),
            const Gap(16),
            TextFieldUi(
              labelText: 'Last name',
              hintText: 'e.g. Doe',
              focusNode: controller.lastNameFocus,
              nextFocus: controller.emailFocus,
              controller: controller.lastNameController,
              keyboardType: TextInputType.name,
              textInputAction: TextInputAction.next,
              textCapitalization: TextCapitalization.words,
              inputFormatters: [
                TrimInputFormatter(),
                NameInputFormatter(),
              ],
              validator: FormBuilderValidators.compose([
                FormBuilderValidators.required(
                  errorText: 'Last name is required',
                ),
              ]),
            ),
            const Gap(16),
            TextFieldUi(
              labelText: 'Email address',
              hintText: 'e.g. john.doe@gmail.com',
              focusNode: controller.emailFocus,
              nextFocus: controller.phoneFocus,
              controller: controller.emailController,
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.next,
              enabled: false,
              inputFormatters: [
                TrimInputFormatter(),
                LowerCaseInputFormatter(),
              ],
              validator: FormBuilderValidators.compose([
                FormBuilderValidators.required(
                  errorText: 'Email address is required',
                ),
                FormBuilderValidators.email(
                  errorText: 'Invalid email address format',
                ),
              ]),
            ),
            const Gap(16),
            TextFieldUi(
              labelText: 'Phone number',
              hintText: 'e.g. +1234567890',
              focusNode: controller.phoneFocus,
              controller: controller.phoneController,
              keyboardType: TextInputType.phone,
              textInputAction: TextInputAction.done,
              enabled: false,
              onEditingComplete: controller.saveChanges,
            ),
          ],
        ),
      ),
    );
  }
}
