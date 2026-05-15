import 'dart:io' show Platform;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart' show EdgeInsetsExtension, SizeExtension;
import 'package:get/get.dart';
import 'package:rovvo/src/data/data_sources/local/key_value_storage_service.dart';
import 'package:rovvo/src/data/data_sources/local/listeners/biometrics_preference.listener.dart';
import 'package:rovvo/src/modules/dashboard/profile/delete_account/presentation/widgets/confirm_account_deletion_modal.ui.dart';
import 'package:rovvo/src/modules/dashboard/profile/overview/controller/profile_overview.controller.dart';
import 'package:rovvo/src/modules/dashboard/profile/overview/presentation/widgets/header.ui.dart';
import 'package:rovvo/src/modules/dashboard/profile/overview/presentation/widgets/logout_modal.ui.dart';
import 'package:rovvo/src/presentation/resources/res.dart';
import 'package:rovvo/src/presentation/utility/ui_helpers.utils.dart';
import 'package:rovvo/src/presentation/widgets.dart';

class ProfileOverviewUi extends StatefulWidget {
  const ProfileOverviewUi({super.key});

  @override
  State<ProfileOverviewUi> createState() => _ProfileOverviewUiState();
}

class _ProfileOverviewUiState extends State<ProfileOverviewUi> with SingleTickerProviderStateMixin {
  late ProfileController controller;

  @override
  void initState() {
    controller = Get.put(ProfileController());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => removePrimaryFocusFromUiElement(context),
      child: Scaffold(
        appBar: const EmptyAppBarUi(),
        body: SafeArea(
          child: CustomScrollView(
            controller: controller.scrollController,
            physics: const BouncingScrollPhysics(
              parent: AlwaysScrollableScrollPhysics(),
            ),
            slivers: [
              SliverFillRemaining(
                hasScrollBody: false,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Gap(24),
                    const Center(child: ProfileOverviewHeaderUi()),
                    const Gap(24),
                    Padding(
                      padding: AppStyles.pagePadding.r,
                      child: NavSectionUi(
                        title: 'ACCOUNT',
                        items: [
                          ListItemUi(
                            title: 'Personal information',
                            icon: AppIcons.editUser,
                            showArrowIcon: true,
                            showBorder: true,
                            onTap: controller.openPersonalInformationPage,
                          ),
                          ListItemUi(
                            title: 'Recipients',
                            icon: AppIcons.userGroup,
                            showArrowIcon: true,
                            showBorder: true,
                            onTap: controller.openRecipientsPage,
                          ),
                          ListItemUi(
                            title: 'Account limits',
                            icon: AppIcons.speedometer,
                            showBorder: true,
                            showArrowIcon: true,
                            onTap: controller.openAccountLimitsPage,
                          ),
                          ListItemUi(
                            title: 'App preferences',
                            icon: AppIcons.sliders,
                            showArrowIcon: true,
                            onTap: controller.openAppPreferencesPage,
                          ),
                        ],
                      ),
                    ),
                    const Gap(32),
                    Padding(
                      padding: AppStyles.pagePadding.r,
                      child: NavSectionUi(
                        title: 'SECURITY',
                        items: [
                          ListItemUi(
                            title: 'Change password',
                            icon: AppIcons.lock,
                            showArrowIcon: true,
                            showBorder: true,
                            onTap: controller.openChangePasswordPage,
                          ),
                          ListItemUi(
                            title: 'Change PIN',
                            icon: AppIcons.passcode,
                            showArrowIcon: true,
                            showBorder: true,
                            onTap: controller.openChangePinPage,
                          ),
                          ListItemUi(
                            title: 'Devices & sessions',
                            icon: AppIcons.phone,
                            showArrowIcon: true,
                            showBorder: true,
                            onTap: controller.openManageDevicesPage,
                          ),
                          BiometricsPreferenceListener(
                            builder: (isBiometricsEnabled) {
                              return ListItemUi(
                                title: 'Activate biometrics',
                                icon: Platform.isIOS ? AppIcons.faceId : AppIcons.fingerprint,
                                trailing: SwitchUi(
                                  value: isBiometricsEnabled,
                                  onChanged: (val) {
                                    if (val) {
                                      keyValueStorageService
                                        ..enableBiometricsAuth()
                                        ..automaticallyEnableBiometricsAuthOnSignIn();
                                    } else {
                                      keyValueStorageService
                                        ..disableBiometricsAuth()
                                        ..disableAutomaticallyEnablingBiometricsAuthOnSignIn();
                                    }
                                  },
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                    const Gap(32),
                    Padding(
                      padding: AppStyles.pagePadding.r,
                      child: NavSectionUi(
                        title: 'ABOUT',
                        items: [
                          ListItemUi(
                            title: 'Our rates',
                            icon: AppIcons.scales,
                            showArrowIcon: true,
                            showBorder: true,
                            onTap: controller.openOurRatesPage,
                          ),
                          ListItemUi(
                            title: 'Support & FAQ',
                            icon: AppIcons.headPhones,
                            showArrowIcon: true,
                            showBorder: true,
                            onTap: controller.openSupportPage,
                          ),
                          ListItemUi(
                            title: 'Privacy policy',
                            icon: AppIcons.shieldFile,
                            showArrowIcon: true,
                            showBorder: true,
                            onTap: () => openUrl(privacyPolicyUrl),
                          ),
                          ListItemUi(
                            title: 'Terms of service',
                            icon: AppIcons.checkFile,
                            showArrowIcon: true,
                            onTap: () => openUrl(termsOfServiceUrl),
                          ),
                        ],
                      ),
                    ),
                    const Gap(32),
                    Padding(
                      padding: AppStyles.pagePadding.r,
                      child: NavSectionUi(
                        items: [
                          ListItemUi(
                            title: 'Rate Rovvo',
                            icon: AppIcons.hearts,
                            showArrowIcon: true,
                            showBorder: true,
                            onTap: controller.openStore,
                          ),
                          const ListItemUi(
                            title: 'Log out',
                            icon: AppIcons.exit,
                            showArrowIcon: true,
                            showBorder: true,
                            onTap: showLogoutModal,
                          ),
                          ListItemUi(
                            title: 'Delete account',
                            icon: AppIcons.trash,
                            iconColor: context.utilityRed400,
                            titleColor: context.utilityRed500,
                            showArrowIcon: true,
                            onTap: showConfirmAccountDeletionModal,
                          ),
                        ],
                      ),
                    ),
                    const Gap(64),
                    TextUi.bodyMedium(
                      'Version 1.0.0',
                      fontWeight: FontWeight.w600,
                      color: context.contentTertiaryInverse,
                      textAlign: TextAlign.center,
                    ),
                    const Gap(16),
                    Image.asset(
                      AppImages.rovvoHero,
                      height: 72.r,
                      color: context.contentBrand.withValues(alpha: 0.2),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// I want to send my backend dev specs of the api requests the FE will be making....
// Now for create account flow, from start
// the user only hits the create account endpoint after
