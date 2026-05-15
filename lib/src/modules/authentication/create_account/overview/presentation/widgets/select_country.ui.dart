import 'dart:math' show min;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart' show EdgeInsetsExtension, SizeExtension;
import 'package:get/get.dart';
import 'package:rovvo/src/domain/extensions/extensions.dart';
import 'package:rovvo/src/modules/authentication/create_account/overview/controller/create_account.controller.dart';
import 'package:rovvo/src/presentation/resources/res.dart';
import 'package:rovvo/src/presentation/utility/ui_helpers.utils.dart';
import 'package:rovvo/src/presentation/widgets.dart';

class SelectCountryUi extends GetView<CreateAccountController> {
  const SelectCountryUi({super.key});

  @override
  CreateAccountController get controller => Get.put(CreateAccountController());

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => removePrimaryFocusFromUiElement(context),
      child: Scaffold(
        body: SafeArea(
          child: Padding(
            padding: AppStyles.pagePadding.r,
            child: CustomScrollView(
              physics: const ClampingScrollPhysics(
                parent: BouncingScrollPhysics(),
              ),
              slivers: [
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      const Gap(20),
                      const PageHeaderUi(
                        title: 'What country do you reside in?',
                        subtitle: 'This is required to personalize your experience and for regulatory purposes',
                      ),
                      const Gap(32),
                      ModalDropDownUi(
                        name: 'country',
                        labelText: 'Country of residence',
                        hintText: 'Select country',
                        headerTitle: 'Select your country of residence',
                        items: controller.supportedCountries,
                        maxHeight: context.height * .75,
                        minHeight: min(320.r, context.height * .5),
                        showItemRadioButton: false,
                        onChanged: (value) {
                          controller.selectedCountry.value = value;
                        },
                        itemBuilderLeading: (item, {required bool isSelected}) {
                          return SvgAssetUi(
                            item.value?.flagFromISOCode() ?? '',
                            height: 32,
                            width: 32,
                          );
                        },
                        valueLeading: (context, selectedCountry) {
                          if (selectedCountry?.isEmpty ?? true) {
                            return const SizedBox.shrink();
                          }

                          return SvgAssetUi(
                            selectedCountry?.value?.flagFromISOCode() ?? '',
                            height: 16,
                            width: 16,
                          );
                        },
                      ),
                      const Spacer(),
                      const Gap(24),
                      AppSlideInRight(
                        key: const Key('select_country_button'),
                        child: Obx(
                          () => ButtonUi.primary(
                            text: context.continueText,
                            onPressed: controller.selectedCountry.value.isNotEmpty
                                ? controller.navigateToAboutUserPage
                                : null,
                          ),
                        ),
                      ),
                      const Gap(16),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
