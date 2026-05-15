import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:rovvo/src/presentation/resources/res.dart';
import 'package:rovvo/src/presentation/utility/ui_helpers.utils.dart';
import 'package:rovvo/src/presentation/widgets.dart';

class TermsAndPrivacyPolicySectionUi extends StatelessWidget {
  const TermsAndPrivacyPolicySectionUi({super.key});

  @override
  Widget build(BuildContext context) {
    return TextUi.rich(
      TextSpanUi(
        context,
        children: [
          WidgetSpan(
            alignment: PlaceholderAlignment.middle,
            child: SvgAssetUi(
              AppIcons.shieldTick,
              height: 16,
              width: 16,
              color: context.contentSecondary,
            ),
          ),
          TextSpanUi(context, text: ' '),
          TextSpanUi(
            context,
            text: 'By clicking continue, you agree to our ',
          ),
          TextSpanUi(
            context,
            text: 'Terms of Service',
            spanStyle: AppTypography.bodySmall.copyWith(
              fontWeight: FontWeight.w600,
              color: context.contentBrand,
            ),
            recognizer: TapGestureRecognizer()..onTap = () => openUrl(termsOfServiceUrl),
          ),
          TextSpanUi(context, text: ' and '),
          TextSpanUi(
            context,
            text: 'Privacy Policy',
            spanStyle: AppTypography.bodySmall.copyWith(
              fontWeight: FontWeight.w600,
              color: context.contentBrand,
            ),
            recognizer: TapGestureRecognizer()..onTap = () => openUrl(privacyPolicyUrl),
          ),
        ],
      ),
      style: AppTypography.bodySmall.copyWith(
        color: context.contentSecondary,
        textBaseline: TextBaseline.alphabetic,
      ),
      textAlign: TextAlign.center,
    );
  }
}
