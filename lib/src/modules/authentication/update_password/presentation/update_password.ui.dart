import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart' show EdgeInsetsExtension;
import 'package:get/get.dart';
import 'package:rovvo/src/data/enums/password_update_type.enum.dart';
import 'package:rovvo/src/data/enums/view_state.enum.dart';
import 'package:rovvo/src/modules/authentication/update_password/controller/update_password.controller.dart';
import 'package:rovvo/src/modules/authentication/update_password/presentation/widgets/update_password_form.ui.dart';
import 'package:rovvo/src/presentation/resources/res.dart';
import 'package:rovvo/src/presentation/utility/ui_helpers.utils.dart';
import 'package:rovvo/src/presentation/widgets.dart';

class UpdatePasswordUi extends GetView<UpdatePasswordController> {
  const UpdatePasswordUi({super.key});

  @override
  UpdatePasswordController get controller => Get.put(UpdatePasswordController());

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        GestureDetector(
          onTap: () => removePrimaryFocusFromUiElement(context),
          child: Scaffold(
            appBar: controller.passwordUpdateType.isSetup ? null : const AppBarWithBackwardsCompatibility(),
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
                                  title: switch (controller.passwordUpdateType) {
                                    PasswordUpdateTypeEnum.setup => 'Setup Password',
                                    PasswordUpdateTypeEnum.reset => 'Reset Password',
                                    PasswordUpdateTypeEnum.change => 'Change Password',
                                  },
                                  subtitle: 'Set up a strong login password',
                                ),
                                const Gap(24),
                                const UpdatePasswordFormUi(),
                                const Gap(24),
                                const Spacer(),
                                ListenableBuilder(
                                  listenable: Listenable.merge([
                                    controller.newPasswordController,
                                    controller.confirmNewPasswordController,
                                    if (controller.passwordUpdateType.isChange) ...[
                                      controller.currentPasswordController,
                                    ],
                                  ]),
                                  builder: (context, _) {
                                    return Obx(
                                      () => ButtonUi.primary(
                                        text: switch (controller.passwordUpdateType) {
                                          PasswordUpdateTypeEnum.setup => 'Set Password',
                                          PasswordUpdateTypeEnum.reset => 'Reset Password',
                                          PasswordUpdateTypeEnum.change => 'Change Password',
                                        },
                                        loading: controller.viewState.isBusy,
                                        onPressed: controller.isButtonDisabled ? null : controller.updatePassword,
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
        if (!controller.passwordUpdateType.isSetup) ...[
          GetBuilder<UpdatePasswordController>(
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
