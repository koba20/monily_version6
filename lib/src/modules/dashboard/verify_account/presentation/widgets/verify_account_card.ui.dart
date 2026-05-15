import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart'
    show BorderRadiusExtension, EdgeInsetsExtension, SizeExtension;
import 'package:rovvo/src/data/enums/enums.dart';
import 'package:rovvo/src/modules/dashboard/verify_account/presentation/verify_account.ui.dart';
import 'package:rovvo/src/presentation/resources/res.dart';
import 'package:rovvo/src/presentation/widgets.dart';

class VerifyAccountCardUi extends StatelessWidget {
  const VerifyAccountCardUi({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 12,
      ).r,
      decoration: BoxDecoration(
        color: context.utilityBlue100,
        borderRadius: AppRadius.radiusXl.r,
        border: Border.all(
          color: context.utilityBlue200,
          width: 0.5.r,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextUi.bodyMedium(
                      'Get Verified!',
                      color: context.utilityBlue800,
                      fontWeight: FontWeight.w600,
                    ),
                    const Gap(4),
                    TextUi.bodySmall(
                      'Unlock full access to Rovvo\nby getting verified.',
                      color: context.utilityBlue800,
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
                backgroundColor: context.utilityBlue200,
              ),
            ],
          ),
          const Gap(16),
          ButtonUi.primary(
            text: 'Verify Account',
            size: ButtonSize.small,
            backgroundColor: context.utilityBlue500,
            onPressed: showVerifyAccount,
          ),
        ],
      ),
    );
  }
}
