import 'package:flutter/material.dart';
import 'package:rovvo/src/data/data_sources/local/listeners/user.listener.dart';
import 'package:rovvo/src/data/enums/password_update_type.enum.dart';
import 'package:rovvo/src/domain/extensions/string.extensions.dart';
import 'package:rovvo/src/domain/services/services.dart';
import 'package:rovvo/src/presentation/global_widgets/modal.ui.dart';
import 'package:rovvo/src/presentation/resources/res.dart';

class PasswordUpdatedOutcomeUi extends StatelessWidget {
  const PasswordUpdatedOutcomeUi({
    required this.passwordUpdateType,
    super.key,
  });

  final PasswordUpdateTypeEnum passwordUpdateType;

  @override
  Widget build(BuildContext context) {
    return UserListener(
      builder: (currentUser, _) {
        return BasicModalUi(
          img: AppGifs.success,
          title: switch (passwordUpdateType) {
            PasswordUpdateTypeEnum.setup =>
              currentUser.firstName.isNullOrEmpty ? 'Welcome to Rovvo!' : 'Welcome ${currentUser.firstName}!',
            _ => 'Password Updated!',
          },
          subtitleText: switch (passwordUpdateType) {
            PasswordUpdateTypeEnum.setup => 'Your profile has been successfully created',
            _ => 'Your password has been successfully updated. You can now use it to access your account as usual',
          },
          primaryButtonText: switch (passwordUpdateType) {
            PasswordUpdateTypeEnum.setup => 'Go Home',
            PasswordUpdateTypeEnum.change => 'Done',
            PasswordUpdateTypeEnum.reset => 'Log in',
          },
          onPrimaryButtonPressed: switch (passwordUpdateType) {
            PasswordUpdateTypeEnum.setup => () => navigationService.navigateToAndRemoveUntil(
              Routes.dashboard,
            ),
            PasswordUpdateTypeEnum.change => () => navigationService.popUntil(
              Routes.dashboard,
            ),
            PasswordUpdateTypeEnum.reset => () => navigationService.popUntil(
              Routes.login,
            ),
          },
        );
      },
    );
  }
}
