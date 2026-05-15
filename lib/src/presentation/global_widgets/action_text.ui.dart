import 'package:flutter/material.dart';
import 'package:rovvo/src/presentation/resources/res.dart';
import 'package:rovvo/src/presentation/widgets.dart';

class ActionTextUi extends StatelessWidget {
  const ActionTextUi({
    required this.action,
    required this.actionText,
    required this.description,
    this.textAlign = TextAlign.center,
    this.actionIcon,
    super.key,
    this.descriptionStyle,
  });

  final String description;
  final String actionText;
  final VoidCallback action;
  final String? actionIcon;
  final TextAlign? textAlign;
  final TextStyle? descriptionStyle;

  @override
  Widget build(BuildContext context) {
    return TextUi.rich(
      TextSpanUi(
        context,
        text: '$description ',
        children: [
          if (actionText.isNotEmpty) ...[
            WidgetSpan(
              alignment: PlaceholderAlignment.middle,
              child: ButtonUi.tertiary(
                text: actionText,
                icon: actionIcon,
                foregroundColor: context.contentBrand,
                backgroundColor: Colors.transparent,
                onPressed: action,
              ),
            ),
          ],
        ],
      ),
      textAlign: textAlign,
      style:
          descriptionStyle ??
          AppTypography.bodyMedium.copyWith(
            color: context.contentPrimary,
            fontWeight: FontWeight.w500,
          ),
    );
  }
}
