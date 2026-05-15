import 'dart:async' show Future;

import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:get/get.dart';
import 'package:rovvo/src/data/data_sources/remote/exceptions/custom_exception.dart';
import 'package:rovvo/src/data/dummy/countries.dummy.dart';
import 'package:rovvo/src/data/enums/enums.dart';
import 'package:rovvo/src/domain/mixins/mixins.dart';
import 'package:rovvo/src/domain/services/navigation/navigation.service.dart';
import 'package:rovvo/src/domain/utilities/typedefs.dart' show JSON;
import 'package:rovvo/src/presentation/utility/flushbar/show_flushbar.helper.dart';

class EnterPhoneNumberController extends GetxController with UserDataMixin, ViewStateMixin {
  late TextEditingController phoneController;
  late bool isAccountSetupFlow;
  late Rx<Country> selectedCountry;
  late GlobalKey<FormBuilderState> formKey;

  @override
  void onInit() {
    final args = Get.arguments as JSON? ?? {};
    phoneController = TextEditingController(
      text: args['phone'] as String? ?? currentUser.phone,
    );
    isAccountSetupFlow = args['isAccountSetupFlow'] as bool? ?? false;
    selectedCountry = Rx<Country>(args['selectedCountry'] as Country? ?? countries.first);
    formKey = GlobalKey<FormBuilderState>(debugLabel: 'Enter phone number');
    super.onInit();
    updateSeletedCountryOnInit();
  }

  @override
  void onClose() {
    phoneController.dispose();
    super.onClose();
  }

  void updateSeletedCountryOnInit() {
    final actualCountryData = countries.firstWhereOrNull(
      (c) => c.code.toLowerCase() == selectedCountry.value.code.toLowerCase(),
    );

    if (actualCountryData != null) {
      selectedCountry.value = actualCountryData;
    }
  }

  Future<void> sendOtpToPhone() async {
    try {
      formKey.currentState?.save();
      if (!formKey.currentState!.validate()) {
        return;
      }

      viewState = ViewState.busy;

      await Future<void>.delayed(
        const Duration(seconds: 1),
      );

      navigationService
          .nestedPush(
            'createAccount',
            Routes.verifyPhoneOtp,
            arguments: {
              'isAccountSetupFlow': true,
              'selectedCountry': selectedCountry.value,
              'phoneNumber': '+${selectedCountry.value.dialCode}${phoneController.text.trim()}',
            },
          )
          ?.ignore();
    } on CustomException catch (e) {
      showFlushBar(
        message: e.message,
      );
    } finally {
      viewState = ViewState.idle;
    }
  }
}
