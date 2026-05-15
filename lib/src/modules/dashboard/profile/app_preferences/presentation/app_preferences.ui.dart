import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart' show EdgeInsetsExtension;
import 'package:get/get.dart';
import 'package:rovvo/src/data/data_sources/local/listeners/theme.listener.dart';
import 'package:rovvo/src/data/enums/enums.dart';
import 'package:rovvo/src/modules/dashboard/profile/app_preferences/controller/app_preferences.controller.dart';
import 'package:rovvo/src/modules/dashboard/profile/app_preferences/presentation/widgets/change_language_modal.ui.dart';
import 'package:rovvo/src/modules/dashboard/profile/app_preferences/presentation/widgets/change_theme_modal.ui.dart';
import 'package:rovvo/src/presentation/resources/res.dart';
import 'package:rovvo/src/presentation/widgets.dart';

class AppPreferencesUi extends GetView<AppPreferencesController> {
  const AppPreferencesUi({super.key});

  @override
  AppPreferencesController get controller => Get.put(AppPreferencesController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppBarWithBackwardsCompatibility(),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(
            parent: AlwaysScrollableScrollPhysics(),
          ),
          padding: AppStyles.pagePadding.r,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Gap(24),
              const PageHeaderUi(
                title: 'App Preferences',
              ),
              const Gap(32),
              NavSectionUi(
                items: [
                  Obx(
                    () => ListItemUi(
                      title: 'Allow push notifications',
                      showBorder: true,
                      trailing: SwitchUi(
                        value: controller.allowPushNotifications.value,
                        onChanged: (val) {
                          controller.allowPushNotifications.value = val;
                        },
                      ),
                    ),
                  ),
                  ThemeListener(
                    builder: (mode, _) => ListItemUi(
                      title: 'Theme',
                      // icon: AppIcons.sliders,
                      showArrowIcon: true,
                      showBorder: true,
                      trailing: BadgeUi(
                        size: BadgeSize.small,
                        status: UiStatusEnum.neutral,
                        label: mode.name.capitalizeFirst ?? '',
                      ),
                      onTap: openChangeThemeModal,
                    ),
                  ),
                  const ListItemUi(
                    title: 'Language',
                    showArrowIcon: true,
                    trailing: BadgeUi(
                      size: BadgeSize.small,
                      status: UiStatusEnum.info,
                      label: 'English',
                    ),
                    onTap: openChangeLanguageModal,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
