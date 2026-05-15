import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rovvo/src/presentation/resources/res.dart';
import 'package:rovvo/src/presentation/utility/animations/button_pressed_animation.util.dart';
import 'package:rovvo/src/presentation/widgets.dart';

class SuggestedActionsUi extends StatelessWidget {
  const SuggestedActionsUi({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final bgColor = context.isDarkMode ? context.utilityGray100.withValues(alpha: 0.3) : context.utilityGray50;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextUi.bodyMedium(
          'Suggestions for you',
          fontWeight: FontWeight.w600,
          color: context.contentPrimary,
          height: 24.r / 16,
          letterSpacing: -0.5,
        ),
        const Gap(12),
        Row(
          children: [
            Expanded(
              child: ButtonPressAnimation(
                onTap: () {},
                child: Container(
                  padding: const EdgeInsets.all(8).r,
                  decoration: BoxDecoration(
                    color: bgColor,
                    borderRadius: AppRadius.radiusXl.r,
                    border: Border.all(
                      color: context.utilityGray200,
                      width: 0.5.r,
                    ),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(
                        height: 64.r,
                        child: Image.asset(
                          AppImages.convert,
                          width: 72.r,
                          fit: BoxFit.fitWidth,
                        ),
                      ),
                      const Gap(8),
                      TextUi.bodyMedium(
                        'Convert money',
                        fontWeight: FontWeight.w500,
                        color: context.contentPrimary,
                      ),
                      const Gap(8),
                    ],
                  ),
                ),
              ),
            ),
            const Gap(12),
            Expanded(
              child: ButtonPressAnimation(
                onTap: () {},
                child: Container(
                  padding: const EdgeInsets.all(8).r,
                  decoration: BoxDecoration(
                    color: bgColor,
                    borderRadius: AppRadius.radiusXl.r,
                    border: Border.all(
                      color: context.utilityGray200,
                      width: 0.5.r,
                    ),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(
                        height: 64.r,
                        child: Image.asset(
                          AppImages.percent,
                          width: 72.r,
                          fit: BoxFit.fitWidth,
                        ),
                      ),
                      const Gap(8),
                      TextUi.bodyMedium(
                        'View rates',
                        fontWeight: FontWeight.w500,
                        color: context.contentPrimary,
                      ),
                      const Gap(8),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
