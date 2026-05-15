import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart' show EdgeInsetsExtension;
import 'package:get/get.dart';
import 'package:rovvo/src/data/enums/view_state.enum.dart';
import 'package:rovvo/src/domain/extensions/string.extensions.dart';
import 'package:rovvo/src/modules/authentication/verifications/phone/verify_phone/controller/verify_phone_otp.controller.dart';
import 'package:rovvo/src/presentation/resources/res.dart';
import 'package:rovvo/src/presentation/utility/ui_helpers.utils.dart';
import 'package:rovvo/src/presentation/widgets.dart';

class VerifyPhoneOtpUi extends GetView<VerifyPhoneOtpController> {
  const VerifyPhoneOtpUi({super.key});

  @override
  VerifyPhoneOtpController get controller => Get.put(VerifyPhoneOtpController());

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        GestureDetector(
          onTap: () => removePrimaryFocusFromUiElement(context),
          child: Scaffold(
            appBar: controller.isAccountSetupFlow
                ? null
                : const AppBarWithBackwardsCompatibility(
                    actions: [
                      NeedHelpButtonUi(),
                    ],
                  ),
            body: SafeArea(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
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
                                PageHeaderUi(
                                  title: 'Verify phone number',
                                  subtitleWidget: TextUi.rich(
                                    TextSpanUi(
                                      context,
                                      text: 'Enter the 6-digit code we just sent to ',
                                      children: [
                                        TextSpanUi(
                                          context,
                                          text: controller.isAccountSetupFlow
                                              ? controller.phoneNumber
                                              : controller.phoneNumber
                                                    .obscureText(
                                                      leftVisibleChars: 0,
                                                      rightVisibleChars: 5,
                                                      obscuringChar: '*',
                                                    )
                                                    .removeAllWhitespace,
                                          spanStyle: AppTypography.bodyMedium.copyWith(
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ],
                                    ),
                                    style: AppTypography.bodyMedium.copyWith(
                                      color: context.contentTertiary,
                                    ),
                                  ),
                                ),
                                const Gap(24),
                                PinFieldUi(
                                  length: otpLength,
                                  controller: controller.otpController,
                                  onChanged: controller.updatePin,
                                  onCompleted: (_) => controller.verifyPhoneNumber(),
                                ),
                                const Gap(16),
                                Obx(
                                  () => ActionTextUi(
                                    action: controller.resendOtpToEmail,
                                    actionText: controller.otpTimedOut ? 'Resend Code' : '',
                                    textAlign: TextAlign.left,
                                    description:
                                        "Didn't get the code?${controller.otpTimedOut ? '' : ' Resend in ${controller.resendTimer.value < 10 ? "00:0${controller.resendTimer.value}" : "00:${controller.resendTimer.value}"}'}",
                                  ),
                                ),
                                const Gap(40),
                                ValueListenableBuilder(
                                  valueListenable: controller.otpController,
                                  builder: (context, value, _) {
                                    return Obx(
                                      () => ButtonUi.primary(
                                        text: context.continueText,
                                        loading: controller.viewState.isBusy,
                                        onPressed: value.text.length == otpLength ? controller.verifyPhoneNumber : null,
                                      ),
                                    );
                                  },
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
          GetBuilder<VerifyPhoneOtpController>(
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
