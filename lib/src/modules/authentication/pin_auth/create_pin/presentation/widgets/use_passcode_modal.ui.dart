import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rovvo/src/domain/services/services.dart';
import 'package:rovvo/src/modules/authentication/pin_auth/create_pin/controller/create_pin.controller.dart';
import 'package:rovvo/src/presentation/resources/res.dart';
import 'package:rovvo/src/presentation/widgets.dart';

void showCommonPinNudgeModal({
  required String title,
  required String subtitle,
}) {
  navigationService.openBottomSheet<void>(
    CommonPINNudgeModalUi(
      title: title,
      subtitle: subtitle,
    ),
    routeName: Routes.commonPinNudge,
  );
}

class CommonPINNudgeModalUi extends GetView<CreatePinController> {
  const CommonPINNudgeModalUi({
    required this.title,
    required this.subtitle,
    super.key,
  });

  final String title;
  final String subtitle;

  @override
  CreatePinController get controller => Get.put(CreatePinController());

  @override
  Widget build(BuildContext context) {
    return BasicModalUi(
      title: title,
      titleGap: 16,
      subtitleText: subtitle,
      img: AppImages.pinIllustration,
      imgHeight: 140,
      useSecondaryButton: true,
      secondaryButtonText: 'Enter a different PIN',
      onSecondaryButtonPressed: () {
        navigationService.goBack();
        controller.updatePin('');
      },
      primaryButtonText: 'Continue',
      onPrimaryButtonPressed: () {
        navigationService.goBack();
        Future<void>.delayed(
          AppDurations.regular,
          controller.navigateToConfirmPin,
        );
      },
    );
  }
}
