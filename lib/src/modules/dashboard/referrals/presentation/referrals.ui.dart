import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart' hide ContextExtensionss;
import 'package:rovvo/src/data/enums/enums.dart';
import 'package:rovvo/src/modules/dashboard/referrals/controller/referrals.controller.dart';
import 'package:rovvo/src/modules/dashboard/referrals/presentation/widgets/referral_card.ui.dart';
import 'package:rovvo/src/presentation/resources/res.dart';
import 'package:rovvo/src/presentation/utility/ui_helpers.utils.dart';
import 'package:rovvo/src/presentation/widgets.dart';

class ReferralsUi extends StatefulWidget {
  const ReferralsUi({super.key});

  @override
  State<ReferralsUi> createState() => _ReferralsUiState();
}

class _ReferralsUiState extends State<ReferralsUi> {
  late ReferralsController controller;

  @override
  void initState() {
    controller = Get.put(ReferralsController());
    super.initState();
  }

  @override
  void dispose() {
    Get.delete<ReferralsController>(force: true);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => removePrimaryFocusFromUiElement(context),
      child: CollapsibleHeaderScaffoldUi(
        enableSoftEdgeBlur: true,
        title: context.referAFriendAndEarn,
        titleStyle: AppTypography.titleLarge,
        subtitleStyle: AppTypography.bodySmall,
        subtitle: context.shareYourReferralCodeWithFriends,
        slivers: [
          SliverPadding(
            padding: AppStyles.pagePadding.r,
            sliver: SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Gap(24),
                  // Promo Card
                  Container(
                    padding: const EdgeInsets.all(16).r,
                    decoration: BoxDecoration(
                      borderRadius: AppRadius.radiusXl.r,
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          context.utilityBrand500,
                          context.utilityBrand600,
                        ],
                      ),
                    ),
                    child: Row(
                      children: [
                        Image.asset(
                          AppImages.coin3D,
                          height: 56.r,
                          width: 56.r,
                          cacheWidth: 200,
                          cacheHeight: 200,
                        ),
                        const Gap(12),
                        const Expanded(
                          child: TextUi.bodyMedium(
                            'Invite friends and earn rewards together!',
                            fontWeight: FontWeight.w600,
                            color: AppColors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Gap(24),
                  Container(
                    padding: const EdgeInsets.all(8).r,
                    decoration: BoxDecoration(
                      color: context.isDarkMode ? context.utilityGray100.withValues(alpha: 0.3) : context.utilityGray50,
                      borderRadius: AppRadius.radiusL.r,
                      border: Border.all(
                        color: context.utilityGray200,
                        width: 0.5.r,
                      ),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const Gap(4),
                        Padding(
                          padding: const EdgeInsets.only(left: 8).r,
                          child: TextUi.bodySmall(
                            context.yourReferralCode,
                            fontWeight: FontWeight.w600,
                            color: context.contentPrimary,
                            height: 24.r / 16,
                            letterSpacing: -0.5,
                          ),
                        ),
                        const Gap(4),
                        Row(
                          children: [
                            const Gap(12),
                            Expanded(
                              child: TextUi.titleLarge(
                                controller.referralCode,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 4,
                                color: context.contentPrimary,
                              ),
                            ),
                            CopyButtonUi(
                              text: controller.referralCode,
                              backgroundColor: context.utilityBlue50,
                              borderColor: context.utilityBlue100,
                              foregroundColor: context.utilityBlue600,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const Gap(24),
                  // Stats Section
                  if (controller.hasReferrals) ...[
                    Row(
                      children: [
                        Expanded(
                          child: _StatCard(
                            label: context.totalReferrals,
                            value: controller.items.length.toString(),
                            icon: AppIcons.userGroup,
                          ),
                        ),
                        const Gap(12),
                        Expanded(
                          child: _StatCard(
                            label: context.totalEarned,
                            value: '\$${controller.totalEarnings.toStringAsFixed(2)}',
                            icon: AppIcons.dollarCurrencyCircle,
                            valueColor: context.contentPositive,
                          ),
                        ),
                      ],
                    ),
                    const Gap(24),
                  ],
                  // Referrals Section Header
                  const Gap(8),
                  TextUi.bodyMedium(
                    context.yourReferrals,
                    fontWeight: FontWeight.w600,
                    color: context.contentPrimary,
                    height: 24.r / 16,
                    letterSpacing: -0.5,
                  ),
                  const Gap(8),
                  // Empty state
                  if (!controller.hasReferrals) ...[
                    const Gap(8),
                    Image.asset(
                      AppImages.emptyState,
                      height: 80.r,
                      width: 80.r,
                    ),
                    const Gap(8),
                    TextUi.bodySmall(
                      context.yourReferralsWillAppearHereOnce,
                      color: context.contentSecondary,
                      textAlign: TextAlign.center,
                    ),
                    const Gap(24),
                  ],
                ],
              ),
            ),
          ),
          // Referrals List
          if (controller.hasReferrals) ...[
            const SliverToBoxAdapter(child: Gap(8)),
            SliverToBoxAdapter(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: AppStyles.pagePadding.r,
                child: Obx(
                  () => Row(
                    children: [
                      BadgeUi(
                        label: context.allText,
                        size: BadgeSize.small,
                        isSelected: controller.selectedFilter.value == null,
                        labelWeight: controller.selectedFilter.value == null ? FontWeight.w500 : FontWeight.w400,
                        unselectedBackground: context.theme.scaffoldBackgroundColor,
                        unselectedBorderColor: context.utilityGray300,
                        status: controller.selectedFilter.value == null ? UiStatusEnum.brand : null,
                        onTap: () => controller.setFilter(null),
                      ),
                      const Gap(8),
                      ...ReferralStatusEnum.values.map((status) {
                        return Padding(
                          padding: const EdgeInsets.only(right: 8).r,
                          child: BadgeUi(
                            label: status.label(context),
                            size: BadgeSize.small,
                            isSelected: controller.selectedFilter.value == status,
                            labelWeight: controller.selectedFilter.value == status ? FontWeight.w500 : FontWeight.w400,
                            unselectedBackground: context.theme.scaffoldBackgroundColor,
                            unselectedBorderColor: context.utilityGray300,
                            status: controller.selectedFilter.value == status ? UiStatusEnum.brand : null,
                            onTap: () => controller.setFilter(status),
                          ),
                        );
                      }),
                    ],
                  ),
                ),
              ),
            ),
            const SliverToBoxAdapter(child: Gap(12)),
            SliverPadding(
              padding: AppStyles.pagePadding.r,
              sliver: Obx(
                () => SliverList.builder(
                  itemCount: controller.filteredItems.length,
                  itemBuilder: (context, index) {
                    final referral = controller.filteredItems[index];
                    return ReferredUserCardUi(
                      referral: referral,
                    );
                  },
                ),
              ),
            ),
          ],
          // Bottom spacing
          const SliverToBoxAdapter(
            child: Gap(100),
          ),
        ],
        bottomNavigationBar: BottomAppBarUi(
          children: [
            ButtonUi.primary(
              text: context.inviteAFriend,
              onPressed: controller.inviteFriend,
            ),
          ],
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.label,
    required this.value,
    required this.icon,
    this.valueColor,
  });

  final String label;
  final String value;
  final String icon;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16).r,
      decoration: BoxDecoration(
        color: context.surfaceL1,
        borderRadius: AppRadius.radiusL.r,
        border: Border.all(
          color: context.borderPrimary,
          width: 0.5.r,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              SvgAssetUi(
                icon,
                height: 16,
                width: 64916,
                color: context.contentTertiary,
              ),
              const Gap(6),
              Expanded(
                child: TextUi.bodySmall(
                  label,
                  color: context.contentSecondary,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const Gap(8),
          TextUi.titleMedium(
            value,
            fontWeight: FontWeight.w700,
            color: valueColor ?? context.contentPrimary,
          ),
        ],
      ),
    );
  }
}
