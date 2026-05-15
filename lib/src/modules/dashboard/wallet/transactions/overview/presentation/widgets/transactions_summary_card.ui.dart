import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rovvo/src/data/dummy/transactions.dummy.dart';
import 'package:rovvo/src/data/enums/transactions_intent.enum.dart';
import 'package:rovvo/src/modules/dashboard/wallet/transactions/overview/presentation/widgets/transaction_card.ui.dart';
import 'package:rovvo/src/presentation/resources/res.dart';
import 'package:rovvo/src/presentation/utility/animations/button_pressed_animation.util.dart';
import 'package:rovvo/src/presentation/widgets.dart';

class WalletTransactionsSummaryUi extends StatefulWidget {
  const WalletTransactionsSummaryUi({
    this.intent = TransactionsIntentEnum.fiat,
    this.transactionsCount = 3,
    super.key,
  });

  final TransactionsIntentEnum intent;
  final int transactionsCount;

  @override
  State<WalletTransactionsSummaryUi> createState() => _WalletTransactionsSummaryUiState();
}

class _WalletTransactionsSummaryUiState extends State<WalletTransactionsSummaryUi> {
  @override
  Widget build(BuildContext context) {
    // return NavSectionUi(
    //   titleStyle: AppTypography.bodyMedium.copyWith(
    //     letterSpacing: -0.5,
    //   ),
    //   padding: const EdgeInsets.symmetric(
    //     horizontal: 16,
    //     vertical: 12,
    //   ),
    //   titleWidget: ButtonPressAnimation(
    //     onTap: () {},
    //     child: Row(
    //       children: [
    //         TextUi.bodyLarge(
    //           'Activity',
    //           fontWeight: FontWeight.w600,
    //           color: context.contentPrimary,
    //           height: 24.r / 16,
    //           letterSpacing: -0.5,
    //         ),
    //         SvgAssetUi(
    //           AppIcons.rightArrow,
    //           width: 20,
    //           height: 20,
    //           color: context.contentTertiary,
    //         ),
    //       ],
    //     ),
    //   ),
    //   items: [
    //     ...dummyTransactions.take(3).map((transaction) {
    //       return GestureDetector(
    //         behavior: HitTestBehavior.translucent,
    //         onTap: () {},
    //         child: TransactionCardUi(
    //           transaction: transaction,
    //           intent: widget.intent,
    //           isOnDashboard: true,
    //         ),
    //       );
    //     }),
    //   ],
    // );
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 8,
      ).r,
      decoration: BoxDecoration(
        color: context.isDarkMode ? context.utilityGray100.withValues(alpha: 0.3) : context.utilityGray50,
        borderRadius: AppRadius.radiusXl.r,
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
          ButtonPressAnimation(
            onTap: () {},
            alignment: Alignment.centerLeft,
            child: Row(
              children: [
                TextUi.bodyMedium(
                  'Activity',
                  fontWeight: FontWeight.w600,
                  color: context.contentPrimary,
                  height: 24.r / 16,
                  letterSpacing: -0.5,
                ),
                if (dummyTransactions.isNotEmpty) ...[
                  SvgAssetUi(
                    AppIcons.rightArrow,
                    width: 18,
                    height: 18,
                    color: context.contentTertiary,
                  ),
                ],
              ],
            ),
          ),
          const Gap(8),
          if (dummyTransactions.isEmpty) ...[
            const Gap(8),
            Image.asset(
              AppImages.emptyState,
              height: 80.r,
              width: 80.r,
            ),
            const Gap(8),
            TextUi.bodySmall(
              'Start making transactions to see them here',
              color: context.contentPrimary,
              textAlign: TextAlign.center,
            ),
            const Gap(24),
          ] else
            ...dummyTransactions.take(3).map((transaction) {
              return GestureDetector(
                behavior: HitTestBehavior.translucent,
                onTap: () {},
                child: TransactionCardUi(
                  transaction: transaction,
                  intent: widget.intent,
                  isOnDashboard: true,
                ),
              );
            }),
        ],
      ),
    );
  }
}
