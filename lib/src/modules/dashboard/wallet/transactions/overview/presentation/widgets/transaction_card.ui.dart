import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart' show EdgeInsetsExtension, SizeExtension;
import 'package:rovvo/src/data/dtos/dto.dart';
import 'package:rovvo/src/data/enums/enums.dart';
import 'package:rovvo/src/domain/extensions/extensions.dart';
import 'package:rovvo/src/presentation/resources/res.dart';
import 'package:rovvo/src/presentation/widgets.dart';

class TransactionCardUi extends StatelessWidget {
  const TransactionCardUi({
    required this.transaction,
    this.isOnDashboard = false,
    this.intent = TransactionsIntentEnum.fiat,
    super.key,
  });

  final WalletTransactionDto transaction;
  final TransactionsIntentEnum intent;
  final bool isOnDashboard;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8).r,
      child: Row(
        children: [
          SizedBox(
            height: 36.r,
            width: 36.r,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  height: 36.r,
                  width: 36.r,
                  padding: const EdgeInsets.all(2).r,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: switch (transaction.transactionStatus) {
                        TransactionStatusEnum.success => context.utilityGreen500,
                        TransactionStatusEnum.pending => context.utilityOrange500,
                        TransactionStatusEnum.failed => context.utilityRed500,
                      },
                      strokeAlign: BorderSide.strokeAlignOutside,
                      width: 0.5.r,
                    ),
                  ),
                  child: Container(
                    height: 32.r,
                    width: 32.r,
                    padding: const EdgeInsets.all(8).r,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: context.utilityYellow50,
                    ),
                    child: SvgAssetUi(
                      AppIcons.upRightArrow,
                      color: context.utilityBrand500,
                    ),
                  ),
                ),
                Positioned(
                  right: -2.r,
                  bottom: -1.r,
                  child: Container(
                    height: 16.r,
                    width: 16.r,
                    alignment: Alignment.center,
                    padding: const EdgeInsets.all(1.5).r,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: switch (transaction.transactionStatus) {
                        TransactionStatusEnum.success => context.utilityGreen400,
                        TransactionStatusEnum.pending => context.utilityOrange400,
                        TransactionStatusEnum.failed => context.utilityRed400,
                      },
                      border: Border.all(
                        color: context.isDarkMode ? AppColors.neutral200 : AppColors.white,
                        width: 1.5.r,
                      ),
                    ),
                    child: SvgAssetUi(
                      switch (transaction.transactionStatus) {
                        TransactionStatusEnum.success => AppIcons.check,
                        TransactionStatusEnum.pending => AppIcons.clockArms,
                        TransactionStatusEnum.failed => AppIcons.close,
                      },
                      color: context.isDarkMode ? AppColors.neutral200 : AppColors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const Gap(8),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                //title + transaction amount
                SizedBox(
                  height: 20.r,
                  child: Row(
                    children: [
                      Expanded(
                        child: TextUi.bodyMedium(
                          transaction.description ?? '',
                          fontWeight: FontWeight.w500,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          color: context.contentPrimary,
                        ),
                      ),
                      const Gap(12),
                      QuickRevealUi(
                        child: TextUi.bodyMedium(
                          "${(transaction.currency ?? 'NGN').getCurrencySymbol}${transaction.localeAmount}",
                          fontWeight: FontWeight.w500,
                          height: 1.r,
                          color: context.contentPrimary,
                        ),
                      ),
                    ],
                  ),
                ),
                const Gap(4),
                //subtitle + conversion amount (if applicable)
                SizedBox(
                  height: 16.r,
                  child: Row(
                    children: [
                      TextUi.bodySmall(
                        isOnDashboard ? transaction.transactionDateDashboard : transaction.transactionTime,
                        color: context.contentTertiary,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      if (transaction.conversionAmount != null) ...[
                        const Gap(8),
                        Expanded(
                          child: Align(
                            alignment: Alignment.centerRight,
                            child: QuickRevealUi(
                              child: TextUi.bodySmall(
                                '${(transaction.conversionAmountCurrency ?? 'NGN').getCurrencySymbol}${transaction.conversionAmount?.toAmount}',
                                color: context.contentSecondary,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
