import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart' show EdgeInsetsExtension;
import 'package:get/get.dart';
import 'package:rovvo/src/data/enums/view_state.enum.dart';
import 'package:rovvo/src/modules/authentication/verifications/phone/enter_phone_number/controller/enter_phone_number.controller.dart';
import 'package:rovvo/src/modules/authentication/verifications/phone/enter_phone_number/presentation/widgets/enter_phone_number_form.ui.dart';
import 'package:rovvo/src/presentation/resources/res.dart';
import 'package:rovvo/src/presentation/utility/ui_helpers.utils.dart';
import 'package:rovvo/src/presentation/widgets.dart';

class EnterPhoneNumberUi extends GetView<EnterPhoneNumberController> {
  const EnterPhoneNumberUi({super.key});

  @override
  EnterPhoneNumberController get controller => Get.put(EnterPhoneNumberController());

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        GestureDetector(
          onTap: () => removePrimaryFocusFromUiElement(context),
          child: Scaffold(
            appBar: controller.isAccountSetupFlow ? null : const AppBarWithBackwardsCompatibility(),
            body: SafeArea(
              child: Column(
                children: [
                  Obx(
                    () {
                      if (controller.viewState.isIdle) {
                        return const Gap(1.5);
                      }

                      return LinearProgressLoaderUi(
                        loading: controller.viewState.isBusy,
                      );
                    },
                  ),
                  Expanded(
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
                                  title: "What's your phone number?",
                                  subtitle: 'Enter phone number linked to your existing bank account, if available',
                                ),
                                const Gap(24),
                                const EnterPhoneNumberFormUi(),
                                const Gap(40),
                                AppSlideInRight(
                                  key: const Key('enter_phone_number_button'),
                                  child: ListenableBuilder(
                                    listenable: controller.phoneController,
                                    builder: (_, _) {
                                      final phoneNumber = controller.phoneController.text;

                                      return Obx(
                                        () => ButtonUi.primary(
                                          text: context.continueText,
                                          loading: controller.viewState.isBusy,
                                          onPressed: phoneNumber.isNotEmpty ? controller.sendOtpToPhone : null,
                                        ),
                                      );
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
                ],
              ),
            ),
          ),
        ),
        if (!controller.isAccountSetupFlow) ...[
          GetBuilder<EnterPhoneNumberController>(
            id: 'view-state',
            init: controller,
            builder: (controller) {
              if (controller.viewState.isBusy) {
                return const NetworkLoaderUi();
              }

              return const SizedBox.shrink();
            },
          ),
        ],
      ],
    );
  }
}
