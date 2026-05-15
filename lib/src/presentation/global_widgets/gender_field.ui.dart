import 'package:flutter/material.dart';
import 'package:form_builder_validators/form_builder_validators.dart' show FormBuilderValidators;
import 'package:get/get.dart';
import 'package:rovvo/src/data/dtos/dto.dart';
import 'package:rovvo/src/presentation/widgets.dart';

class GenderFieldUi extends StatelessWidget {
  const GenderFieldUi({
    required this.gender,
    required this.onChanged,
    this.enabled = true,
    this.showOthersOption = false,
    super.key,
  });

  final bool enabled;
  final bool showOthersOption;
  final AcceptableValue? gender;
  final ValueChanged<AcceptableValue> onChanged;

  @override
  Widget build(BuildContext context) {
    return ModalDropDownUi(
      name: 'gender',
      enabled: enabled,
      minHeight: context.height * 0.25,
      initialItem: gender,
      headerTitle: 'Select your gender',
      hintText: 'Select an option',
      labelText: 'Gender',
      capitalizeValue: true,
      items: [
        const AcceptableValue(displayName: 'Female', value: 'female'),
        const AcceptableValue(displayName: 'Male', value: 'male'),
        if (showOthersOption) ...[
          const AcceptableValue(displayName: 'Others', value: 'others'),
        ],
      ],
      onChanged: onChanged.call,
      validator: FormBuilderValidators.compose([
        FormBuilderValidators.required(
          errorText: 'Kindly select your gender',
        ),
      ]),
    );
  }
}
