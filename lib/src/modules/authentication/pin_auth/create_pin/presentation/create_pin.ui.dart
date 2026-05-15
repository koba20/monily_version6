import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart' show EdgeInsetsExtension;
import 'package:get/get.dart';
import 'package:rovvo/src/modules/authentication/pin_auth/create_pin/controller/create_pin.controller.dart';
import 'package:rovvo/src/presentation/resources/res.dart';
import 'package:rovvo/src/presentation/utility/ui_helpers.utils.dart';
import 'package:rovvo/src/presentation/widgets.dart';

class CreatePinUi extends GetView<CreatePinController> {
  const CreatePinUi({super.key});

  @override
  CreatePinController get controller => Get.put(CreatePinController());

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
                      PageHeaderUi(
                        title: controller.pinUpdateType.isReset ? 'Reset PIN' : 'Create PIN',
                        subtitle:
                            "Enter a 4-digit PIN you'll remember to keep your account safe and authorize transactions.",
                      ),
                      const Gap(24),
                      const Spacer(),
                      Obx(
                        () => NumberPadUi(
                          maxLength: pinLength,
                          defaultValue: controller.pin.value,
                          onCompleted: controller.checkIfPasscodeIsCommon,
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
