import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart' show BorderRadiusExtension, SizeExtension;
import 'package:get/get.dart';
import 'package:rovvo/src/data/data_sources/local/listeners/user.listener.dart';
import 'package:rovvo/src/data/enums/enums.dart';
import 'package:rovvo/src/modules/dashboard/wallet/overview/controller/wallets_overview.controller.dart';
import 'package:rovvo/src/modules/dashboard/wallet/overview/presentation/widgets/account_balance_text.ui.dart';
import 'package:rovvo/src/modules/dashboard/wallet/overview/presentation/widgets/more_wallet_options_modal.ui.dart';
import 'package:rovvo/src/presentation/resources/res.dart';
import 'package:rovvo/src/presentation/widgets.dart';

class AccountsHeroSectionUi extends GetView<WalletController> {
  const AccountsHeroSectionUi({super.key});

  @override
  WalletController get controller => Get.find<WalletController>();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Align(
          child: SizedBox(
            height: BadgeSize.large.height.r,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                UserListener(
                  builder: (currentUser, _) {
                    return BadgeUi(
                      label: 'NGN',
                      labelGap: 8,
                      status: UiStatusEnum.neutral,
                      leading: ClipRRect(
                        borderRadius: AppRadius.radiusPill.r,
                        child: SvgAssetUi(
                          AppIcons.currencyIcon(''),
                          height: BadgeSize.large.iconSize,
                          width: BadgeSize.large.iconSize,
                        ),
                      ),
                      unselectedBackground: context.utilityGray50,
                      unselectedBorderColor: context.utilityGray100,
                      trailingIcon: AppIcons.downArrow,
                      trailingIconColor: context.utilityGray500,
                      onTap: () {},
                    );
                  },
                ),
              ],
            ),
          ),
        ),
        const Gap(24),
        TextUi.bodySmall(
          'Total Spending Balance',
          color: context.contentTertiary,
          fontWeight: FontWeight.w500,
          textAlign: TextAlign.center,
        ),
        const Center(
          child: AccountBalanceTextUi(
            currency: 'NGN',
            balance: 0,
          ),
        ),
        const Gap(24),
        SizedBox(
          height: 40.r,
          child: Row(
            children: [
              Expanded(
                child: ButtonUi.primary(
                  size: ButtonSize.medium,
                  leadingIcon: AppIcons.add,
                  text: 'Add',
                  onPressed: () {},
                ),
              ),
              const Gap(12),
              Expanded(
                child: ButtonUi.primary(
                  size: ButtonSize.medium,
                  leadingIcon: AppIcons.upRightArrow,
                  backgroundColor: context.utilityBrand500.withValues(alpha: 0.1),
                  foregroundColor: context.contentBrand,
                  borderColor: context.borderBrand.withValues(alpha: 0.1),
                  text: 'Send',
                  onPressed: () {},
                ),
              ),
              const Gap(8),
              ButtonUi.primary(
                text: '',
                size: ButtonSize.medium,
                leadingIcon: AppIcons.dotsHorizontal,
                shrinkWrap: true,
                iconColor: context.utilityBrand900,
                backgroundColor: context.utilityBrand500.withValues(alpha: 0.1),
                borderColor: context.borderBrand.withValues(alpha: 0.1),
                padding: EdgeInsets.zero,
                onPressed: showMoreWalletOptions,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
