import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart' show EdgeInsetsExtension;
import 'package:get/get.dart';
import 'package:rovvo/src/data/enums/view_state.enum.dart';
import 'package:rovvo/src/modules/authentication/verifications/email/enter_email_address/controller/enter_email_address.controller.dart';
import 'package:rovvo/src/modules/authentication/verifications/email/enter_email_address/presentation/widgets/enter_email_address_form.ui.dart';
import 'package:rovvo/src/presentation/resources/res.dart';
import 'package:rovvo/src/presentation/utility/ui_helpers.utils.dart';
import 'package:rovvo/src/presentation/widgets.dart';

class EnterEmailAddressUi extends GetView<EnterEmailAddressController> {
  const EnterEmailAddressUi({super.key});

  @override
  EnterEmailAddressController get controller => Get.put(EnterEmailAddressController());

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        GestureDetector(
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
                            title: 'Forgot your password?',
                            subtitle:
                                'Not to worry, It happens to all of us. Enter your email address to reset your password.',
                          ),
                          const Gap(24),
                          const EnterEmailAddressFormUi(),
                          const Gap(40),
                          AppSlideInRight(
                            key: const Key('send_email_otp_button'),
                            child: ListenableBuilder(
                              listenable: controller.emailController,
                              builder: (_, _) {
                                final email = controller.emailController.text;
                                final hasEnteredValidEmail = email.isNotEmpty && email.isEmail;

                                return ButtonUi.primary(
                                  text: context.continueText,
                                  onPressed: hasEnteredValidEmail ? controller.sendOtpToEmail : null,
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
          ),
        ),
        GetBuilder<EnterEmailAddressController>(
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
    );
  }
}
