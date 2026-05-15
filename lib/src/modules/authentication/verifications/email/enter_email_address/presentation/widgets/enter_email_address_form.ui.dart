import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show FilteringTextInputFormatter;
import 'package:form_builder_validators/form_builder_validators.dart' show FormBuilderValidators;
import 'package:get/get.dart';
import 'package:rovvo/src/domain/input_formatters/trim_input.formatter.dart';
import 'package:rovvo/src/modules/authentication/verifications/email/enter_email_address/controller/enter_email_address.controller.dart';
import 'package:rovvo/src/presentation/resources/res.dart';
import 'package:rovvo/src/presentation/utility/ui_helpers.utils.dart';
import 'package:rovvo/src/presentation/widgets.dart';

class EnterEmailAddressFormUi extends GetView<EnterEmailAddressController> {
  const EnterEmailAddressFormUi({super.key});

  @override
  EnterEmailAddressController get controller => Get.put(EnterEmailAddressController());

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => removePrimaryFocusFromUiElement(context),
      child: AppSlideInRight(
        key: const Key('forgot_password_email_field'),
        child: TextFieldUi(
          labelText: 'Email addresses',
          hintText: 'e.g. john.doe@gmail.com',
          autovalidateMode: AutovalidateMode.onUserInteraction,
          controller: controller.emailController,
          keyboardType: TextInputType.emailAddress,
          inputFormatters: [
            TrimInputFormatter(),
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
    );
  }
}
