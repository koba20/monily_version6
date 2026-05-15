import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart'
    show BorderRadiusExtension, EdgeInsetsExtension, SizeExtension;
import 'package:rovvo/src/presentation/resources/res.dart';
import 'package:rovvo/src/presentation/utility/animations/button_pressed_animation.util.dart';
import 'package:rovvo/src/presentation/widgets.dart';

class ReachOutToSupportCardUi extends StatelessWidget {
  const ReachOutToSupportCardUi({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ButtonPressAnimation(
      onTap: () {},
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 12,
        ).r,
        decoration: BoxDecoration(
          color: context.isDarkMode ? context.utilityBlue100.withValues(alpha: 0.3) : context.utilityBlue50,
          borderRadius: AppRadius.radiusXl.r,
          border: Border.all(
            color: context.utilityBlue200,
            width: 0.5.r,
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextUi.bodyMedium(
                    'Need Help?',
                    color: context.contentPrimary,
                    fontWeight: FontWeight.w600,
                  ),
                  const Gap(4),
                  TextUi.bodySmall(
                    "If you're experiencing issues, our support team is here to help.",
                    color: context.contentSecondary,
                    letterSpacing: -0.4,
                    fontWeight: FontWeight.w500,
                  ),
                ],
              ),
            ),
            const Gap(8),
            SizedBox(
              height: 60.r,
              child: Image.asset(
                AppImages.chat,
                width: 72.r,
                fit: BoxFit.fitWidth,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
