import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rovvo/src/domain/services/services.dart';
import 'package:rovvo/src/presentation/resources/res.dart';
import 'package:rovvo/src/presentation/widgets.dart';

void showVerifyAccount() {
  navigationService.openBottomSheet<void>(
    const VerifyAccountUi(),
    routeName: Routes.verifyAccount,
  );
}

class VerifyAccountUi extends StatelessWidget {
  const VerifyAccountUi({super.key});

  @override
  Widget build(BuildContext context) {
    return ModalUi(
      // contentPadding: 8,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextUi.bodyLarge(
                      "Let's get started!",
                      color: context.contentPrimary,
                      fontWeight: FontWeight.w600,
                    ),
                    const Gap(4),
                    TextUi.bodySmall(
                      'Unlock full access to Rovvo\nby getting verified.',
                      color: context.contentPrimary,
                      letterSpacing: -0.4,
                      fontWeight: FontWeight.w500,
                    ),
                  ],
                ),
              ),
              const Gap(4),
              CircularProgressIndicatorUi(
                current: 1,
                total: 3,
                size: 48,
                textColor: context.utilityBlue700,
                progressColor: context.utilityBlue700,
                backgroundColor: context.utilityBlue100,
              ),
            ],
          ),
          Container(
            height: .5.r,
            color: context.borderDisabled,
            margin: const EdgeInsets.symmetric(vertical: 16).r,
          ),
          const Gap(8),
          ListItemUi(
            icon: AppIcons.checkVerified,
            title: 'Address Verification',
            subtitle: 'Provide a valid Proof of Address',
            iconHasBg: true,
            verticalPadding: 8,
            iconColor: context.utilityBlue600,
            iconBackgroundColor: context.utilityBlue50,
            trailing: CheckBoxUi.circular(
              value: true,
              valueColor: context.utilityGreen500,
              onChanged: (_) {},
            ),
          ),
          const Gap(4),
          ListItemUi(
            icon: AppIcons.checkVerified,
            title: 'Verify your BVN',
            subtitle: 'Confirm your identity with your BVN',
            iconHasBg: true,
            verticalPadding: 8,
            showArrowIcon: true,
            iconColor: context.utilityBlue600,
            iconBackgroundColor: context.utilityBlue50,
            // trailing: CheckBoxUi.circular(
            //   value: true,
            //   valueColor: context.utilityGreen500,
            //   onChanged: (_) {},
            // ),
          ),
          const Gap(4),
          ListItemUi(
            icon: AppIcons.checkVerified,
            title: 'Verify your Identity',
            subtitle: 'Provide a valid ID (Passport is recommended)',
            iconHasBg: true,
            verticalPadding: 8,
            iconColor: context.utilityBlue600,
            iconBackgroundColor: context.utilityBlue50,
            showArrowIcon: true,
            // trailing: CheckBoxUi.circular(
            //   value: true,
            //   valueColor: context.utilityGreen500,
            //   onChanged: (_) {},
            // ),
          ),
          const Gap(16),
        ],
      ),
    );
  }
}
