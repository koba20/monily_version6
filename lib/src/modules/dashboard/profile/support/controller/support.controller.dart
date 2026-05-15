import 'dart:developer' show log;

import 'package:flutter/services.dart' show PlatformException;
import 'package:get/get.dart';
import 'package:open_mail/open_mail.dart';
import 'package:rovvo/src/presentation/resources/strings.res.dart';
import 'package:rovvo/src/presentation/utility/ui_helpers.utils.dart';

class SupportController extends GetxController {
  final deviceHasMailApps = true.obs;

  @override
  void onInit() {
    checkIfDeviceHasMailApps();
    super.onInit();
  }

  void openFaq() {}

  void openLiveChat() {}

  void makeCallToSupport() {
    final supportPhoneNumberUri = Uri(
      scheme: 'tel',
      path: supportPhoneNumber,
    );

    openUrl(supportPhoneNumberUri.toString());
  }

  Future<void> checkIfDeviceHasMailApps() async {
    try {
      final mailApps = await OpenMail.getMailApps();
      deviceHasMailApps.value = mailApps.isNotEmpty;
    } on PlatformException catch (e, s) {
      log(
        e.toString(),
        stackTrace: s,
      );
      deviceHasMailApps.value = false;
    } catch (e) {
      log(e.toString());
      deviceHasMailApps.value = false;
    }
  }

  Future<void> openMailAppToSendMail() async {
    try {
      await OpenMail.composeNewEmailInMailApp(
        nativePickerTitle: 'Pick an app to send mail',
        emailContent: EmailContent(
          to: [supportEmail],
          subject: 'MyRovvo Support',
        ),
      );
    } on PlatformException catch (e, s) {
      log(
        e.toString(),
        stackTrace: s,
      );
    } catch (e) {
      log(e.toString());
    }
  }
}
