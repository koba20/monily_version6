import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rovvo/src/modules/authentication/create_account/overview/controller/create_account.controller.dart';
import 'package:rovvo/src/presentation/utility/ui_helpers.utils.dart';
import 'package:rovvo/src/presentation/widgets.dart';
import 'package:rovvo/src/routing/observers/create_account_nav_observer.dart';

class CreateAccountUi extends GetView<CreateAccountController> {
  const CreateAccountUi({super.key});

  @override
  CreateAccountController get controller => Get.put(CreateAccountController());

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) {
          controller.onBackButtonTapped();
        }
      },
      child: GestureDetector(
        onTap: () => removePrimaryFocusFromUiElement(context),
        child: Scaffold(
          appBar: AppBarWithBackwardsCompatibility(
            onIconTap: controller.onBackButtonTapped,
            centerTitle: true,
            titleWidget: Obx(
              () {
                return ProgressBarUi(
                  currentIndex: controller.currentPageIndex.value,
                  length: 4,
                );
              },
            ),
            actions: const [
              NeedHelpButtonUi(
                showLiveChat: false,
                isIconOnly: true,
              ),
            ],
          ),
          body: SafeArea(
            child: Navigator(
              key: controller.navigatorKey,
              onGenerateRoute: controller.onGenerateRoute,
              observers: [
                CreateAccountNavigatorObserver(
                  onPop: controller.onRoutePop,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
