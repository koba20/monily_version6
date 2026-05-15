import 'package:flutter/material.dart';
import 'package:rovvo/src/domain/services/services.dart';
import 'package:rovvo/src/presentation/resources/res.dart';
import 'package:rovvo/src/presentation/utility/ui_helpers.utils.dart';
import 'package:rovvo/src/presentation/widgets.dart';

void showPasswordConfirmationModal({
  required Future<void> Function() onConfirm,
  required TextEditingController passwordController,
  required FocusNode passwordFocus,
}) {
  navigationService.openBottomSheet<void>(
    PasswordConfirmationModalUi(
      onConfirm: onConfirm,
      passwordController: passwordController,
      passwordFocus: passwordFocus,
    ),
    routeName: 'confirm-password',
  );
}

class PasswordConfirmationModalUi extends StatelessWidget {
  const PasswordConfirmationModalUi({
    required this.onConfirm,
    required this.passwordController,
    required this.passwordFocus,
    super.key,
  });

  final Future<void> Function() onConfirm;
  final TextEditingController passwordController;
  final FocusNode passwordFocus;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => removePrimaryFocusFromUiElement(context),
      child: ModalUi(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const TextUi.titleLarge(
              'Finalize Deletion',
              fontWeight: FontWeight.w600,
            ),
            const Gap(8),
            TextUi.bodyMedium(
              'Enter your password to permanently delete your account. This action cannot be undone.',
              color: context.contentSecondary,
            ),
            const Gap(24),
            PasswordFieldUi(
              controller: passwordController,
              focusNode: passwordFocus,
              labelText: 'Password',
              hintText: 'Enter your password',
              isFromLogin: true,
              usePasswordValidator: false,
              textInputAction: TextInputAction.done,
            ),
            const Gap(24),
            ListenableBuilder(
              listenable: passwordController,
              builder: (_, _) {
                final isPasswordEmpty = passwordController.text.trim().isEmpty;
                return ButtonUi.primary(
                  text: 'Delete Account',
                  isDestructive: true,
                  onPressed: isPasswordEmpty ? null : onConfirm,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
