import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart' show EdgeInsetsExtension;
import 'package:get/get.dart';
import 'package:rovvo/src/data/enums/view_state.enum.dart';
import 'package:rovvo/src/modules/authentication/pin_auth/confirm_pin/controller/confirm_pin.controller.dart';
import 'package:rovvo/src/presentation/resources/res.dart';
import 'package:rovvo/src/presentation/utility/ui_helpers.utils.dart';
import 'package:rovvo/src/presentation/widgets.dart';

class ConfirmPinUi extends GetView<ConfirmPinController> {
  const ConfirmPinUi({super.key});

  @override
  ConfirmPinController get controller => Get.put(ConfirmPinController());

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => removePrimaryFocusFromUiElement(context),
      child: Scaffold(
        appBar: controller.pinUpdateType.isSetup ? null : const AppBarWithBackwardsCompatibility(),
        body: SafeArea(
          child: Padding(
            padding: AppStyles.pagePadding.r,
            child: CustomScrollView(
              slivers: [
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Gap(24),
                      const PageHeaderUi(
                        title: 'Confirm PIN',
                        subtitle: 'Just one more time, enter the new 4 digit pin.',
                      ),
                      const Gap(24),
                      const Spacer(),
                      Obx(
                        () => NumberPadUi(
                          maxLength: pinLength,
                          isLoading: controller.viewState.isBusy,
                          defaultValue: controller.pin.value,
                          errorMessage: controller.errorMessage.value ?? '',
                          onCompleted: () => controller.comparePinsForMatch(context),
                          onChanged: (value) {
                            controller.updatePin(value);
                          },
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
