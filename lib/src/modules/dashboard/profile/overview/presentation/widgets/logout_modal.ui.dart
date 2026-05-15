import 'package:flutter/material.dart';
import 'package:rovvo/src/domain/services/services.dart';
import 'package:rovvo/src/presentation/resources/res.dart';
import 'package:rovvo/src/presentation/widgets.dart';

void showLogoutModal() {
  navigationService.openBottomSheet<void>(
    const LogoutModalUi(),
    routeName: Routes.logout,
  );
}

class LogoutModalUi extends StatelessWidget {
  const LogoutModalUi({super.key});

  @override
  Widget build(BuildContext context) {
    return BasicModalUi(
      img: AppImages.logout,
      title: 'Log out?',
      contentPadding: 0,
      titleGap: 8,
      subtitleText: "You'll be signed out of Rovvo and need to log in again to access your account.",
      secondaryButtonText: 'No, Cancel',
      primaryButtonText: 'Yes, Log out',
      useSecondaryButton: true,
      isPrimaryButtonDestructive: true,
      onSecondaryButtonPressed: navigationService.goBack,
      onPrimaryButtonPressed: () {
        // TODO(Nino): Implement logout functionality
        navigationService.navigateToAndRemoveUntil(
          Routes.onboarding,
        );
      },
    );
  }
}
