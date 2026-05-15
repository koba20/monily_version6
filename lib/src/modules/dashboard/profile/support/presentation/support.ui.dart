import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart' show EdgeInsetsExtension;
import 'package:get/get.dart';
import 'package:rovvo/src/modules/dashboard/profile/support/controller/support.controller.dart';
import 'package:rovvo/src/presentation/resources/res.dart';
import 'package:rovvo/src/presentation/utility/ui_helpers.utils.dart';
import 'package:rovvo/src/presentation/widgets.dart';
import 'package:url_launcher/url_launcher.dart' show LaunchMode;

class SupportUi extends GetView<SupportController> {
  const SupportUi({super.key});

  @override
  SupportController get controller => Get.put(SupportController());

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
                title: 'Support & FAQ',
              ),
              const Gap(32),
              NavSectionUi(
                title: 'GET IN TOUCH',
                items: [
                  ListItemUi(
                    title: 'Live chat',
                    icon: AppIcons.chatBubbles,
                    showArrowIcon: true,
                    showBorder: true,
                    onTap: controller.openLiveChat,
                  ),
                  ListItemUi(
                    title: 'Give us a call',
                    icon: AppIcons.outgoingCall,
                    showArrowIcon: true,
                    showBorder: true,
                    onTap: controller.makeCallToSupport,
                  ),
                  Obx(
                    () => ListItemUi(
                      title: 'Send a mail',
                      icon: AppIcons.mail,
                      showArrowIcon: true,
                      disabled: !controller.deviceHasMailApps.value,
                      onTap: controller.openMailAppToSendMail,
                    ),
                  ),
                ],
              ),
              const Gap(32),
              NavSectionUi(
                title: 'RESOURCES',
                items: [
                  ListItemUi(
                    title: 'Frequently asked questions',
                    icon: AppIcons.messageQuestionCircle,
                    showArrowIcon: true,
                    showBorder: true,
                    onTap: controller.openFaq,
                  ),
                  ListItemUi(
                    title: 'Visit our website',
                    icon: AppIcons.globe,
                    showArrowIcon: true,
                    onTap: () => openUrl(websiteUrl),
                  ),
                ],
              ),
              const Gap(32),
              NavSectionUi(
                title: 'SOCIALS',
                items: [
                  ListItemUi(
                    title: 'Facebook',
                    icon: AppIcons.facebook,
                    showArrowIcon: true,
                    showBorder: true,
                    onTap: () => openUrl(
                      facebookUrl,
                      mode: LaunchMode.externalApplication,
                    ),
                  ),
                  ListItemUi(
                    title: 'Instagram',
                    icon: AppIcons.instagram,
                    showArrowIcon: true,
                    showBorder: true,
                    onTap: () => openUrl(
                      instagramUrl,
                      mode: LaunchMode.externalApplication,
                    ),
                  ),
                  ListItemUi(
                    title: 'LinkedIn',
                    icon: AppIcons.linkedin,
                    showArrowIcon: true,
                    showBorder: true,
                    onTap: () => openUrl(
                      linkedinUrl,
                      mode: LaunchMode.externalApplication,
                    ),
                  ),
                  ListItemUi(
                    title: 'Twitter',
                    icon: AppIcons.twitter,
                    showArrowIcon: true,
                    onTap: () => openUrl(
                      xUrl,
                      mode: LaunchMode.externalApplication,
                    ),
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
