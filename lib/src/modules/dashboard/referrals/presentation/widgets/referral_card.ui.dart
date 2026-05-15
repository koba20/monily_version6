import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart' show EdgeInsetsExtension, SizeExtension;
import 'package:jiffy/jiffy.dart' show Jiffy;
import 'package:rovvo/src/data/dtos/dto.dart';
import 'package:rovvo/src/presentation/resources/res.dart';
import 'package:rovvo/src/presentation/widgets.dart';

class ReferredUserCardUi extends StatelessWidget {
  const ReferredUserCardUi({
    required this.referral,
    super.key,
  });

  final ReferralDto referral;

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
                      color: referral.status.borderColor(context),
                      strokeAlign: BorderSide.strokeAlignOutside,
                      width: 0.5.r,
                    ),
                  ),
                  child: Container(
                    height: 32.r,
                    width: 32.r,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: context.utilityBlue50,
                    ),
                    child: TextUi.bodyMedium(
                      referral.initials,
                      fontWeight: FontWeight.w600,
                      color: context.utilityBrand600,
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
                      color: referral.status.indicatorColor(context),
                      border: Border.all(
                        color: context.isDarkMode ? AppColors.neutral200 : AppColors.white,
                        width: 1.5.r,
                      ),
                    ),
                    child: SvgAssetUi(
                      referral.status.icon,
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
                TextUi.bodySmall(
                  referral.referredUserName,
                  fontWeight: FontWeight.w500,
                  color: context.contentPrimary,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
                const Gap(2),
                TextUi.bodySmall(
                  Jiffy.parseFromDateTime(referral.dateReferred).format(pattern: 'MMM d, yyyy'),
                  color: context.contentTertiary,
                ),
              ],
            ),
          ),
          const Gap(8),
          Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              TextUi.bodySmall(
                referral.status.statusText(context),
                fontWeight: FontWeight.w500,
                color: referral.status.textColor(context),
              ),
              // if (referral.amountTransacted != null) ...[
              //   const Gap(2),
              //   TextUi.bodySmall(
              //     '${referral.status.isCompleted ? '' : ''}'
              //     '\$${referral.amountTransacted!.toStringAsFixed(2)} transacted',
              //     color: context.contentTertiary,
              //   ),
              // ],
            ],
          ),
        ],
      ),
    );
  }
}
