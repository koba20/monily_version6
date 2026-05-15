import 'package:flutter/material.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:get/get.dart';
import 'package:rovvo/src/modules/authentication/update_password/controller/update_password.controller.dart';
import 'package:rovvo/src/presentation/utility/ui_helpers.utils.dart';
import 'package:rovvo/src/presentation/widgets.dart';

class UpdatePasswordFormUi extends GetView<UpdatePasswordController> {
  const UpdatePasswordFormUi({super.key});

  @override
  UpdatePasswordController get controller => Get.put(UpdatePasswordController());

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => removePrimaryFocusFromUiElement(context),
      child: Form(
        key: controller.updatePasswordFormKey,
        child: Column(
          children: [
            if (controller.passwordUpdateType.isChange) ...[
              PasswordFieldUi(
                key: const ObjectKey('current_new_password'),
                name: 'currentPassword',
                labelText: 'Current Password',
                hintText: 'Enter your current password here',
                usePasswordValidator: false,
                controller: controller.currentPasswordController,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                focusNode: controller.currentPasswordFocusNode,
                nextFocus: controller.newPasswordFocusNode,
                textInputAction: TextInputAction.next,
                onChanged: (_) {
                  controller.currentPasswordFieldError.value = null;
                },
                validator: FormBuilderValidators.compose(
                  [
                    (_) {
                      return controller.currentPasswordFieldError.value;
                    },
                  ],
                ),
              ),
              const Gap(16),
            ],
            PasswordFieldUi(
              key: const ObjectKey('new_password'),
              name: 'newPassword',
              labelText: controller.passwordUpdateType.isSetup ? 'Password' : 'New Password',
              hintText: "Enter your ${controller.passwordUpdateType.isSetup ? '' : 'new '}password here",
              usePasswordValidator: false,
              controller: controller.newPasswordController,
              focusNode: controller.newPasswordFocusNode,
              nextFocus: controller.confirmNewPasswordFocusNode,
              textInputAction: TextInputAction.next,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              validator: FormBuilderValidators.compose([
                (value) {
                  if (controller.passwordUpdateType.isChange) {
                    final currentPassword = controller.currentPasswordController.text;
                    if (value == currentPassword) {
                      return 'Password cannot be the same as current password}';
                    }
                  }
                  return null;
                },
              ]),
            ),
            const Gap(16),
            PasswordFieldUi(
              key: const ObjectKey('confirm_new_password'),
              name: 'confirmNewPassword',
              labelText: 'Confirm Password',
              hintText: "Enter your ${controller.passwordUpdateType.isSetup ? '' : 'new '}password here",
              usePasswordValidator: false,
              focusNode: controller.confirmNewPasswordFocusNode,
              controller: controller.confirmNewPasswordController,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              textInputAction: TextInputAction.done,
              validator: FormBuilderValidators.compose([
                (value) {
                  final newPassword = controller.newPasswordController.text;

                  if (value != newPassword) {
                    return 'Passwords do not match';
                  }
                  return null;
                },
              ]),
            ),
            const Gap(16),
            PasswordValidatorUi(
              controller: controller.newPasswordController,
            ),
          ],
        ),
      ),
    );
  }
}
