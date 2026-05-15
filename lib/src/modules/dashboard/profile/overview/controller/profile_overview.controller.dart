import 'dart:io' show Platform;

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rovvo/src/data/enums/enums.dart';
import 'package:rovvo/src/domain/mixins/mixins.dart';
import 'package:rovvo/src/domain/services/navigation/navigation.service.dart';
import 'package:rovvo/src/presentation/resources/res.dart';
import 'package:rovvo/src/presentation/utility/ui_helpers.utils.dart';
import 'package:url_launcher/url_launcher.dart' show LaunchMode;

class ProfileController extends GetxController with UserDataMixin {
  late ScrollController scrollController;

  @override
  void onInit() {
    scrollController = ScrollController();
    super.onInit();
  }

  @override
  void onClose() {
    scrollController.dispose();
    super.onClose();
  }

  void resetScrollPosition() {
    if (!scrollController.hasClients || scrollController.positions.length > 1 || scrollController.offset <= 0) {
      return;
    }

    scrollController.animateTo(
      0,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
  }

  // Account
  void openPersonalInformationPage() {
    navigationService.navigateTo(
      Routes.editPersonalDetails,
    );
  }

  void openRecipientsPage() {}

  void openAccountLimitsPage() {
    navigationService.navigateTo(Routes.accountLimits);
  }

  void openAppPreferencesPage() {
    navigationService.navigateTo(Routes.appPreferences);
  }

  // Security
  void openChangePasswordPage() {
    navigationService.navigateTo(
      Routes.updatePassword,
      arguments: {
        'passwordUpdateType': PasswordUpdateTypeEnum.change,
      },
    );
  }

  void openManageDevicesPage() {
    navigationService.navigateTo(Routes.manageDevices);
  }

  void openChangePinPage() {
    navigationService.navigateTo(
      Routes.changePinAuth,
    );
  }

  // About
  void openOurRatesPage() {
    navigationService.navigateTo(
      Routes.rates,
    );
  }

  void openSupportPage() {
    navigationService.navigateTo(
      Routes.support,
    );
  }

  // Actions
  Future<void> openStore({bool showReviewPage = false}) async {
    final storeUrl = Platform.isIOS ? '$appstoreUrl${showReviewPage ? '?action=write-review' : ''}' : playStoreUrl;

    return openUrl(
      storeUrl,
      mode: LaunchMode.externalApplication,
    );
  }
}
