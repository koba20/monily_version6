import 'package:flutter/material.dart';
import 'package:rovvo/src/data/enums/enums.dart';
import 'package:rovvo/src/presentation/resources/res.dart';
import 'package:rovvo/src/presentation/widgets.dart';

class NeedHelpButtonUi extends StatelessWidget {
  const NeedHelpButtonUi({
    this.showLiveChat = true,
    this.isIconOnly = false,
    super.key,
  });

  final bool showLiveChat;
  final bool isIconOnly;

  @override
  Widget build(BuildContext context) {
    if (isIconOnly) {
      return ButtonUi.tertiary(
        isGrayScale: true,
        isIconOnly: true,
        foregroundColor: context.contentSecondary,
        icon: AppIcons.headPhones,
        onPressed: () {
          if (showLiveChat) {
          } else {}
        },
      );
    }

    return ButtonUi.secondary(
      isGrayScale: true,
      isIconOnly: isIconOnly,
      foregroundColor: context.contentSecondary,
      shrinkWrap: true,
      leadingIcon: AppIcons.headPhones,
      size: ButtonSize.small,
      text: 'Need Help?',
      onPressed: () {
        if (showLiveChat) {
        } else {}
      },
    );
  }
}
