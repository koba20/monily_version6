import 'package:flutter/material.dart';
import 'package:rovvo/src/domain/services/services.dart';
import 'package:rovvo/src/presentation/resources/res.dart';
import 'package:rovvo/src/presentation/widgets.dart';

void showPinResetSuccessPage() {
  navigationService.openBottomSheet<void>(
    const PinResetSuccessModalUi(),
    routeName: Routes.resetPinSuccess,
    isDismissible: false,
  );
}

class PinResetSuccessModalUi extends StatelessWidget {
  const PinResetSuccessModalUi({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BasicModalUi(
      img: AppImages.pinIllustration2,
      imgHeight: 140,
      title: 'Pin Updated',
      subtitleText: 'Your security pin has been updated successfully.',
      primaryButtonText: 'Sign In',
      onPrimaryButtonPressed: () => navigationService.navigateToAndRemoveUntil(
        Routes.signInViaPin,
      ),
    );
  }
}
