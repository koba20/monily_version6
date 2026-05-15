import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:rovvo/src/data/data_sources/local/listeners/user.listener.dart';
import 'package:rovvo/src/domain/services/services.dart';
import 'package:rovvo/src/modules/dashboard/dashboard_manager.dart';
import 'package:rovvo/src/modules/dashboard/profile/overview/controller/profile_overview.controller.dart';
import 'package:rovvo/src/presentation/resources/res.dart';
import 'package:rovvo/src/presentation/utility/animations/button_pressed_animation.util.dart';
import 'package:rovvo/src/presentation/widgets.dart';

class WalletOverviewHeaderUi extends StatelessWidget {
  const WalletOverviewHeaderUi({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: AppStyles.pagePadding.copyWith(top: 8, bottom: 8).r,
      child: Row(
        children: [
          ButtonPressAnimation.noShrink(
            onTap: () {
              dashboardManagerProvider.handleTabSelection(2);
              Future<void>.delayed(
                AppDurations.fast, // little delay to switch tab and for controller to be registered
                () {
                  if (Get.isRegistered<ProfileController>()) {
                    Get.find<ProfileController>().resetScrollPosition();
                  }
                },
              );
            },
            child: UserListener(
              builder: (currentUser, _) {
                return Stack(
                  clipBehavior: Clip.none,
                  children: [
                    const UserAvatarUi(
                      size: 36,
                      padding: 2,
                    ),
                    ...[
                      Positioned(
                        right: -8.r,
                        bottom: -4.r,
                        child: Image.asset(
                          AppImages.verified3D,
                          height: 20.r,
                          width: 20.r,
                          cacheHeight: 160,
                          cacheWidth: 160,
                        ),
                      ),
                    ],
                  ],
                );
              },
            ),
          ),
          const Gap(12),
          Expanded(
            child: UserListener(
              builder: (currentUser, _) {
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    TextUi.bodyMedium(
                      'Hi, Oluwaseun',
                      fontWeight: FontWeight.w600,
                      color: context.contentPrimary,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                    ),
                    TextUi.bodySmall(
                      '@odunlade',
                      color: context.contentSecondary,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                    ),
                  ],
                );
              },
            ),
          ),
          ButtonPressAnimation(
            onTap: () => navigationService.navigateTo(Routes.referrals),
            child: Container(
              height: 28.r,
              padding: const EdgeInsets.all(4).r,
              decoration: ShapeDecoration(
                color: context.utilityBrand300.withValues(alpha: 0.2),
                shape: const StadiumBorder(),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset(
                    AppImages.coin3D,
                    height: 20.r,
                    width: 20.r,
                    cacheWidth: 200,
                    cacheHeight: 200,
                  ),
                  const Gap(2),
                  TextUi(
                    'Earn Rewards',
                    style: AppTypography.bodySmall.copyWith(
                      fontStyle: FontStyle.italic,
                      fontWeight: FontWeight.w600,
                      color: context.utilityBrand700,
                      fontSize: 10,
                    ),
                  ),
                  const Gap(8),
                ],
              ),
            ),
          ),
          const Gap(8),
          ButtonPressAnimation(
            onTap: () {},
            child: SizedBox(
              height: 28.r,
              width: 28.r,
              child: Stack(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(4).r,
                    child: SvgAssetUi(
                      AppIcons.bell,
                      height: 20,
                      width: 20,
                      color: context.contentSecondary,
                    ),
                  ),
                  ...[
                    Positioned(
                      top: 1.r,
                      right: 4.r,
                      child: Container(
                        height: 10.r,
                        width: 10.r,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: context.borderBrand,
                          border: Border.all(
                            color: context.surfaceL0,
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
