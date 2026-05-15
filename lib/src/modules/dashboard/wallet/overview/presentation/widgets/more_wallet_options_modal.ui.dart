import 'package:flutter/material.dart';
import 'package:rovvo/src/domain/services/services.dart';
import 'package:rovvo/src/presentation/resources/res.dart';
import 'package:rovvo/src/presentation/widgets.dart';

void showMoreWalletOptions() {
  navigationService.openBottomSheet<void>(
    const MoreWalletOptionsUi(),
    routeName: Routes.walletOptions,
  );
}

class MoreWalletOptionsUi extends StatelessWidget {
  const MoreWalletOptionsUi({super.key});

  @override
  Widget build(BuildContext context) {
    return ModalUi(
      // contentPadding: 8,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextUi.titleLarge(
            'More options',
            color: context.contentPrimary,
            fontWeight: FontWeight.w600,
          ),
          const Gap(16),
          const ListItemUi(
            icon: AppIcons.swap,
            title: 'Convert money',
            iconHasBg: true,
            verticalPadding: 8,
            showArrowIcon: true,
          ),
          const ListItemUi(
            icon: AppIcons.percent,
            title: 'View our rates',
            iconHasBg: true,
            verticalPadding: 8,
            showArrowIcon: true,
          ),
          const ListItemUi(
            icon: AppIcons.speedometer,
            title: 'View account limits',
            iconHasBg: true,
            verticalPadding: 8,
            showArrowIcon: true,
          ),
        ],
      ),
    );
  }
}
