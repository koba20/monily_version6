import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart' show EdgeInsetsExtension, SizeExtension;
import 'package:get/get.dart';
import 'package:soft_edge_blur/soft_edge_blur.dart';
import 'package:rovvo/src/data/enums/view_state.enum.dart';
import 'package:rovvo/src/modules/authentication/create_account/about_user/controller/about_user.controller.dart';
import 'package:rovvo/src/modules/authentication/create_account/about_user/presentation/widgets/form.ui.dart';
import 'package:rovvo/src/modules/authentication/create_account/overview/presentation/widgets/terms_and_privacy_policy_section.ui.dart';
import 'package:rovvo/src/presentation/resources/res.dart' hide ThemeExtension;
import 'package:rovvo/src/presentation/utility/ui_helpers.utils.dart';
import 'package:rovvo/src/presentation/widgets.dart';

class AboutUserUi extends GetView<AboutUserController> {
  const AboutUserUi({super.key});

  @override
  AboutUserController get controller => Get.put(AboutUserController());

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => removePrimaryFocusFromUiElement(context),
      child: Scaffold(
        body: SafeArea(
          child: SoftEdgeBlur(
            edges: [
              EdgeBlur(
                type: EdgeType.bottomEdge,
                size: 40.r,
                sigma: 20,
                tintColor: context.theme.scaffoldBackgroundColor,
                controlPoints: [
                  ControlPoint(
                    position: 0.10,
                    type: ControlPointType.visible,
                  ),
                  ControlPoint(
                    position: 1,
                    type: ControlPointType.transparent,
                  ),
                ],
              ),
            ],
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
                    child: const CustomScrollView(
                      physics: ClampingScrollPhysics(
                        parent: BouncingScrollPhysics(),
                      ),
                      slivers: [
                        SliverList(
                          delegate: SliverChildListDelegate.fixed(
                            [
                              Gap(24),
                              PageHeaderUi(
                                title: "Let's get you started",
                                subtitle: 'Tell us about yourself. You will also be required to verify your email',
                              ),
                              Gap(24),
                              AboutUserFormUi(),
                              Gap(64),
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
        bottomNavigationBar: BottomAppBarUi(
          children: [
            const TermsAndPrivacyPolicySectionUi(),
            const Gap(16),
            AppSlideInRight(
              key: const Key('about_user_button'),
              child: ListenableBuilder(
                listenable: Listenable.merge([
                  controller.firstNameController,
                  controller.passwordController,
                  controller.lastNameController,
                  controller.dateOfBirthController,
                  controller.emailController,
                ]),
                builder: (_, _) {
                  return Obx(
                    () => ButtonUi.primary(
                      text: context.continueText,
                      loading: controller.viewState.isBusy,
                      onPressed: controller.isButtonDisabled ? null : controller.createAccount,
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
