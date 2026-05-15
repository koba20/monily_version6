import 'package:flutter/material.dart';
import 'package:rovvo/src/domain/services/services.dart';
import 'package:rovvo/src/presentation/resources/res.dart';
import 'package:rovvo/src/presentation/widgets.dart';

void showConfirmAccountDeletionModal() {
  navigationService.openBottomSheet<void>(
    const ConfirmAccountDeletionModalUi(),
    routeName: Routes.startAccountDeletion,
  );
}

class ConfirmAccountDeletionModalUi extends StatelessWidget {
  const ConfirmAccountDeletionModalUi({super.key});

  @override
  Widget build(BuildContext context) {
    return BasicModalUi(
      img: AppImages.warning,
      contentPadding: 16,
      titleGap: 16,
      title: "Oh no! Don't go just yet!",
      titleTextAlign: TextAlign.start,
      subtitleTextAlign: TextAlign.start,
      subtitleText:
          "Are you sure you want to delete your account?\n\nIf you're having issues, please reach out to our support team for assistance instead, We're here to help!\n\n"
          'Once you confirm this action, your account and all associated data will be permanently deleted. This action cannot be undone.',
      secondaryButtonText: 'No, Keep my account',
      primaryButtonText: 'Yes, Delete my account',
      useSecondaryButton: true,
      isPrimaryButtonDestructive: true,
      onSecondaryButtonPressed: navigationService.goBack,
      onPrimaryButtonPressed: () {
        navigationService.goBack();
        Future<void>.delayed(
          AppDurations.fast,
          () {
            navigationService.navigateTo(
              Routes.deleteAccount,
            );
          },
        );
      },
    );
  }
}
