import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart'
    show BorderRadiusExtension, EdgeInsetsExtension, SizeExtension;
import 'package:rovvo/src/presentation/global_widgets/gap.ui.dart';
import 'package:rovvo/src/presentation/global_widgets/text.ui.dart';
import 'package:rovvo/src/presentation/resources/res.dart';

class NavSectionUi extends StatelessWidget {
  const NavSectionUi({
    required this.items,
    this.padding,
    this.title = '',
    this.itemsSpacing = 0,
    this.borderRadius = AppRadius.radiusXl,
    super.key,
    this.titleStyle = AppTypography.bodySmall,
    this.titleWidget,
  });

  final String title;
  final Widget? titleWidget;
  final List<Widget> items;
  final EdgeInsets? padding;
  final double itemsSpacing;
  final BorderRadius borderRadius;
  final TextStyle titleStyle;

  @override
  Widget build(BuildContext context) {
    if (title.isEmpty && items.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (title.isNotEmpty) ...[
          TextUi(
            title,
            style: titleStyle,
            fontWeight: FontWeight.w500,
            color: context.contentSecondary,
          ),
          const Gap(8),
        ] else if (titleWidget != null) ...[
          ?titleWidget,
          const Gap(8),
        ],
        AnimatedSize(
          duration: AppDurations.fast,
          reverseDuration: AppDurations.fast,
          curve: Curves.easeInOut,
          alignment: Alignment.topCenter,
          child: Container(
            padding:
                padding ??
                const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 4,
                ).r,
            decoration: BoxDecoration(
              borderRadius: borderRadius.r,
              color: context.utilityGray100.withValues(alpha: 0.3),
              border: Border.all(
                color: context.utilityGray200,
                width: 0.5.r,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              spacing: itemsSpacing,
              children: items,
            ),
          ),
        ),
      ],
    );
  }
}
