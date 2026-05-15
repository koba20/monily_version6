import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:rovvo/src/data/data_sources/local/listeners/user.listener.dart';
import 'package:rovvo/src/data/enums/view_state.enum.dart';
import 'package:rovvo/src/modules/authentication/pin_auth/sign_in_via_pin/controller/sign_in_via_pin.controller.dart';
import 'package:rovvo/src/presentation/resources/res.dart';
import 'package:rovvo/src/presentation/utility/ui_helpers.utils.dart';
import 'package:rovvo/src/presentation/widgets.dart';

class SignInViaPinUi extends GetView<SignInViaPinController> {
  const SignInViaPinUi({super.key});

  @override
  SignInViaPinController get controller => Get.put(SignInViaPinController());

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: GestureDetector(
        onTap: () => removePrimaryFocusFromUiElement(context),
        child: Scaffold(
          appBar: const AppBarUi(
            actions: [
              Center(
                child: NeedHelpButtonUi(
                  showLiveChat: false,
                ),
              ),
            ],
          ),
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
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const Gap(32),
                        UserListener(
                          builder: (currentUser, _) {
                            return Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const UserAvatarUi(),
                                const Gap(16),
                                TextUi(
                                  'Good morning, ${currentUser.firstName ?? 'Oluwaseun'}',
                                  textAlign: TextAlign.center,
                                  style: AppTypography.titleLarge.copyWith(
                                    color: context.contentSecondary,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: -0.25,
                                    fontSize: 18,
                                  ),
                                ),
                              ],
                            );
                          },
                        ),
                        const Gap(4),
                        TextUi.bodyMedium(
                          'Please enter your pin',
                          color: context.contentTertiary,
                          textAlign: TextAlign.center,
                          letterSpacing: -0.25,
                        ),
                        const Spacer(),
                        Obx(
                          () => NumberPadUi(
                            maxLength: pinLength,
                            defaultValue: controller.pin.value,
                            errorMessage: controller.errorMessage.value ?? '',
                            isForAuth: true,
                            isLoading: controller.viewState.isBusy,
                            availableBiometricsIsFaceId: controller.availableBiometricsIsFaceId.value,
                            onBiometricsButtonTapped: controller.isBiometricsAvailable.value
                                ? () => controller.signIn(isBiometricsAuthFlow: true)
                                : null,
                            onCompleted: controller.signIn,
                            onChanged: controller.updatePin,
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            ButtonUi.tertiary(
                              text: 'Forgot PIN?',
                              onPressed: controller.forgotPin,
                            ),
                            const Gap(8),
                            Container(
                              width: 1,
                              height: 16.r,
                              color: context.borderSecondary,
                            ),
                            const Gap(8),
                            ButtonUi.tertiary(
                              text: 'Sign Out',
                              foregroundColor: context.contentBrand,
                              onPressed: controller.signOut,
                            ),
                          ],
                        ),
                        const Gap(24),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
