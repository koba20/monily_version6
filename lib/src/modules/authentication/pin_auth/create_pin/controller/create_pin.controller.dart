import 'package:get/get.dart';
import 'package:rovvo/src/data/enums/pin_update_type.enum.dart';
import 'package:rovvo/src/domain/mixins/mixins.dart';
import 'package:rovvo/src/domain/services/services.dart';
import 'package:rovvo/src/domain/utilities/typedefs.dart';
import 'package:rovvo/src/modules/authentication/pin_auth/create_pin/presentation/widgets/use_passcode_modal.ui.dart';
import 'package:rovvo/src/presentation/resources/durations.res.dart';

class CreatePinController extends GetxController with UserDataMixin {
  late int index;
  late PinUpdateTypeEnum pinUpdateType;
  late bool isAuthorizeTransactionFlow;

  final pin = ''.obs;

  @override
  void onInit() {
    final args = Get.arguments as JSON? ?? {};
    pinUpdateType = args['pinUpdateType'] as PinUpdateTypeEnum? ?? PinUpdateTypeEnum.setup;

    super.onInit();
  }

  void updatePin(String val) {
    pin.value = val;
    return;
  }

  void checkIfPasscodeIsCommon() {
    final warning = getPinWarning(pin.value);
    if (getPinWarning(pin.value) != null) {
      Future.delayed(
        AppDurations.fast,
        () {
          showCommonPinNudgeModal(
            title: warning!.title,
            subtitle: warning.description,
          );
        },
      );
    } else {
      navigateToConfirmPin();
    }
  }

  ({String title, String description})? getPinWarning(String pin, {String? previousPin}) {
    if (pin.isEmpty) return null;

    bool isRepeating(String pin) => pin.split('').toSet().length == 1;

    bool isSequential(String pin) {
      var ascending = true;
      var descending = true;

      for (var i = 0; i < pin.length - 1; i++) {
        final a = int.parse(pin[i]);
        final b = int.parse(pin[i + 1]);

        if (b != (a + 1) % 10) {
          ascending = false;
        }
        if (b != (a - 1 + 10) % 10) {
          descending = false;
        }
      }

      return ascending || descending;
    }

    bool isMirrored(String pin) {
      for (var i = 0; i < pin.length ~/ 2; i++) {
        if (pin[i] != pin[pin.length - 1 - i]) return false;
      }
      return true;
    }

    bool isBirthdayFormat(String pin) {
      final year = int.tryParse(pin);
      if (year != null && year >= 1900 && year <= (DateTime.now().year)) return true;

      if (pin.length == 4) {
        final month = int.tryParse(pin.substring(0, 2));
        final day = int.tryParse(pin.substring(2));
        if (month != null && day != null) {
          if (month >= 1 && month <= 12 && day >= 1 && day <= 31) return true;
        }
      }

      return false;
    }

    if (previousPin != null && pin == previousPin) {
      return (
        title: 'Time for Something New!',
        description: "Looks like you've used this PIN before. Let's pick a fresh one to keep things secure.",
      );
    }

    if (isRepeating(pin)) {
      return (
        title: "Let's Mix It Up!",
        description:
            'Using the same digit is easy to remember, but also easy to guess. How about something more unique?',
      );
    }

    if (isSequential(pin)) {
      return (
        title: 'A Little Too Easy!',
        description:
            "Sequential numbers like this are often the first ones tried. Let's go with something less predictable!",
      );
    }

    if (isMirrored(pin) && !isRepeating(pin)) {
      return (
        title: 'Nice Pattern!',
        description: 'Clever thinking, but mirrored PINs can be guessed. A random mix would be safer!',
      );
    }

    if (isBirthdayFormat(pin)) {
      return (
        title: 'Hmm, Is That a Date?',
        description: 'Dates are personal but predictable. Try something only you would think of!',
      );
    }

    return null;
  }

  void navigateToConfirmPin() {
    final args = {
      'oldPin': pin.value,
      'pinUpdateType': pinUpdateType,
    };

    if (pinUpdateType.isSetup) {
      navigationService
          .nestedPush(
            'createAccount',
            Routes.confirmPinAuth,
            arguments: args,
          )
          ?.ignore();
    } else {
      navigationService.navigateTo(
        Routes.confirmPinAuth,
        arguments: args,
      );
    }
  }
}
