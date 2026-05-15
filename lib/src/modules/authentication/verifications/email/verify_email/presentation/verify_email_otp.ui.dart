import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart' show EdgeInsetsExtension;
import 'package:get/get.dart';
import 'package:rovvo/src/data/enums/enums.dart';
import 'package:rovvo/src/domain/extensions/extensions.dart';
import 'package:rovvo/src/modules/authentication/verifications/email/verify_email/controller/verify_email_otp.controller.dart';
import 'package:rovvo/src/presentation/resources/res.dart';
import 'package:rovvo/src/presentation/utility/ui_helpers.utils.dart';
import 'package:rovvo/src/presentation/widgets.dart';

class VerifyEmailOtpUi extends GetView<VerifyEmailOtpController> {
  const VerifyEmailOtpUi({super.key});

  @override
  VerifyEmailOtpController get controller => Get.put(VerifyEmailOtpController());

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => removePrimaryFocusFromUiElement(context),
      child: Scaffold(
        appBar: controller.useCase.isAccountSetup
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
                              title: controller.useCase.isResetPin ? 'Check your mail!' : 'Verify email address',
                              subtitleWidget: TextUi.rich(
                                TextSpanUi(
                                  context,
                                  text: 'Enter the 6-digit code we just sent to ',
                                  children: [
                                    TextSpanUi(
                                      context,
                                      text: controller.useCase.isAccountSetup
                                          ? controller.email
                                          : (controller.currentUser.email ?? controller.email).obscureText(),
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
                              onCompleted: (_) => controller.verifyEmail(),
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
                                    onPressed: value.text.length == otpLength ? controller.verifyEmail : null,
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
    );
  }
}
