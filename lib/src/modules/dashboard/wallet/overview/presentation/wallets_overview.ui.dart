import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart' show EdgeInsetsExtension, SizeExtension;
import 'package:get/get.dart';
import 'package:rovvo/src/modules/dashboard/verify_account/presentation/widgets/verify_account_card.ui.dart';
import 'package:rovvo/src/modules/dashboard/wallet/overview/controller/wallets_overview.controller.dart';
import 'package:rovvo/src/modules/dashboard/wallet/overview/presentation/widgets/accounts_hero_section.ui.dart';
import 'package:rovvo/src/modules/dashboard/wallet/overview/presentation/widgets/header.ui.dart';
import 'package:rovvo/src/modules/dashboard/wallet/overview/presentation/widgets/suggested_actions.ui.dart';
import 'package:rovvo/src/modules/dashboard/wallet/transactions/overview/presentation/widgets/transactions_summary_card.ui.dart';
import 'package:rovvo/src/modules/dashboard/widgets/support_card.ui.dart';
import 'package:rovvo/src/presentation/resources/res.dart';
import 'package:rovvo/src/presentation/utility/ui_helpers.utils.dart';
import 'package:rovvo/src/presentation/widgets.dart';

class WalletsOverviewUi extends StatefulWidget {
  const WalletsOverviewUi({super.key});

  @override
  State<WalletsOverviewUi> createState() => _WalletsOverviewUiState();
}

class _WalletsOverviewUiState extends State<WalletsOverviewUi> with SingleTickerProviderStateMixin {
  late WalletController walletController;

  @override
  void initState() {
    walletController = Get.put(WalletController());
    super.initState();
  }

  @override
  void dispose() {
    Get.delete<WalletController>();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => removePrimaryFocusFromUiElement(context),
      child: Scaffold(
        appBar: AppBarUi(
          toolbarHeight: 64.r,
          titleWidget: const WalletOverviewHeaderUi(),
        ),
        body: SafeArea(
          child: CustomScrollView(
            controller: walletController.scrollController,
            physics: const BouncingScrollPhysics(
              parent: AlwaysScrollableScrollPhysics(),
            ),
            slivers: [
              SliverPadding(
                padding: AppStyles.pagePadding.r,
                sliver: const SliverFillRemaining(
                  hasScrollBody: false,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Gap(28),
                      ...[
                        VerifyAccountCardUi(),
                        Gap(24),
                      ],
                      AccountsHeroSectionUi(),
                      Gap(32),
                      WalletTransactionsSummaryUi(
                        key: ValueKey('fiat'),
                      ),
                      Gap(32),
                      SuggestedActionsUi(),
                      Gap(32),
                      ReachOutToSupportCardUi(),
                      Gap(64),
                    ],
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Image.asset(
                  AppImages.rovvoHero,
                  height: 72.r,
                  color: context.contentBrand.withValues(alpha: 0.2),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
