import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart' show EdgeInsetsExtension;
import 'package:get/get.dart';
import 'package:rovvo/src/data/enums/enums.dart';
import 'package:rovvo/src/domain/services/services.dart';
import 'package:rovvo/src/modules/authentication/login/controller/login.controller.dart';
import 'package:rovvo/src/modules/authentication/login/presentation/widgets/form.ui.dart';
import 'package:rovvo/src/presentation/resources/res.dart';
import 'package:rovvo/src/presentation/utility/ui_helpers.utils.dart';
import 'package:rovvo/src/presentation/widgets.dart';

class LoginUi extends GetView<LoginController> {
  const LoginUi({super.key});

  @override
  LoginController get controller => Get.put(LoginController());

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        GestureDetector(
          onTap: () => removePrimaryFocusFromUiElement(context),
          child: Scaffold(
            appBar: AppBarWithBackwardsCompatibility(
              showIcon: navigationService.canGoBack,
              actions: const [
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
                    SliverList(
                      delegate: SliverChildListDelegate.fixed(
                        [
                          const Gap(20),
                          PageHeaderUi(
                            title: context.welcomeBack,
                            subtitle: 'Log in to continue where you left off',
                          ),
                          const Gap(24),
                          const LoginFormUi(),
                          const Gap(16),
                          Align(
                            alignment: Alignment.centerLeft,
                            child: ButtonUi.tertiary(
                              text: 'Forgot your password?',
                              onPressed: controller.startForgotPasswordFlow,
                            ),
                          ),
                          const Gap(40),
                          AppSlideInRight(
                            key: const Key('login_button'),
                            child: ListenableBuilder(
                              listenable: Listenable.merge([
                                controller.emailController,
                                controller.passwordController,
                              ]),
                              builder: (_, _) {
                                return ButtonUi.primary(
                                  text: context.continueText,
                                  onPressed: controller.isButtonDisabled ? null : controller.validateCredentials,
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                    SliverFillRemaining(
                      hasScrollBody: false,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          const Spacer(),
                          const Gap(24),
                          ActionTextUi(
                            action: controller.navigateToSignUp,
                            actionText: 'Sign Up',
                            description: "Don't have an account?",
                          ),
                          const BottomGap(16),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        GetBuilder<LoginController>(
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
