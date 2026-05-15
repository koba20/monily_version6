import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:get/get.dart';
import 'package:rovvo/src/modules/authentication/verifications/phone/enter_phone_number/controller/enter_phone_number.controller.dart';
import 'package:rovvo/src/presentation/utility/ui_helpers.utils.dart';
import 'package:rovvo/src/presentation/widgets.dart';

class EnterPhoneNumberFormUi extends GetView<EnterPhoneNumberController> {
  const EnterPhoneNumberFormUi({super.key});

  @override
  EnterPhoneNumberController get controller => Get.put(EnterPhoneNumberController());

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => removePrimaryFocusFromUiElement(context),
      child: FormBuilder(
        key: controller.formKey,
        child: AppSlideInRight(
          key: const Key('enter_phone_number_field'),
          child: PhoneFieldUi(
            labelText: 'Phone number',
            controller: controller.phoneController,
            canSelectCountry: false,
            selectedCountry: controller.selectedCountry.value,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            helperText:
                'Please enter the phone number matching the one on your legal documents for the best experience',
            onCountrySelected: (country) => controller.selectedCountry.value = country,
          ),
        ),
      ),
    );
  }
}
