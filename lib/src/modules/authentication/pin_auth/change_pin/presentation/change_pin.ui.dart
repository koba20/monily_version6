import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart' show EdgeInsetsExtension;
import 'package:get/get.dart';
import 'package:rovvo/src/data/enums/enums.dart';
import 'package:rovvo/src/modules/authentication/pin_auth/change_pin/controller/change_pin.controller.dart';
import 'package:rovvo/src/presentation/resources/res.dart';
import 'package:rovvo/src/presentation/utility/ui_helpers.utils.dart';
import 'package:rovvo/src/presentation/widgets.dart';

class ChangePinUi extends GetView<ChangePinController> {
  const ChangePinUi({super.key});

  @override
  ChangePinController get controller => Get.put(ChangePinController());

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => removePrimaryFocusFromUiElement(context),
      child: Scaffold(
        appBar: const AppBarWithBackwardsCompatibility(),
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
                        title: 'Change PIN',
                        subtitle: 'For security, please enter your current 4-digit PIN.',
                      ),
                      const Gap(24),
                      const Spacer(),
                      Obx(
                        () => NumberPadUi(
                          maxLength: pinLength,
                          isLoading: controller.viewState.isBusy,
                          defaultValue: controller.pin.value,
                          onCompleted: controller.validateCurrentPin,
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
