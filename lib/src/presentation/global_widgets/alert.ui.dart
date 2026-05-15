import 'dart:math' show min;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart'
    show BorderRadiusExtension, BoxConstraintsExtension, EdgeInsetsExtension, SizeExtension;
import 'package:get/get.dart';
import 'package:rovvo/src/data/enums/enums.dart';
import 'package:rovvo/src/presentation/resources/res.dart';
import 'package:rovvo/src/presentation/utility/animations/button_pressed_animation.util.dart';
import 'package:rovvo/src/presentation/widgets.dart';

class AlertUi extends StatelessWidget {
  const AlertUi({
    this.alertType = AlertType.failed,
    this.title,
    this.titleSpan,
    this.titleColor,
    this.action,
    this.actionText,
    this.onClose,
    this.showIcon = true,
    this.crossAxisAlignment = CrossAxisAlignment.center,
    super.key,
  });

  final AlertType alertType;
  final String? title;
  final TextSpan? titleSpan;
  final Color? titleColor;
  final VoidCallback? action;
  final String? actionText;
  final bool showIcon;
  final VoidCallback? onClose;
  final CrossAxisAlignment crossAxisAlignment;

  @override
  Widget build(BuildContext context) {
    final status = switch (alertType) {
      AlertType.failed => UiStatusEnum.error,
      AlertType.warning => UiStatusEnum.warning,
      AlertType.success => UiStatusEnum.success,
      AlertType.info => UiStatusEnum.info,
    };

    return ButtonPressAnimation(
      onTap: action,
      child: Container(
        // width: min(context.width, 420.r),
        padding: const EdgeInsets.all(12).r,
        constraints: BoxConstraints(
          minHeight: 32.r,
          maxWidth: min(context.width, 420),
        ),
        decoration: BoxDecoration(
          color: status.bgColor(context).withValues(alpha: 1),
          borderRadius: AppRadius.radiusL.r,
          border: Border.all(
            color: status.borderColor(context),
            width: 0.5.r,
            strokeAlign: BorderSide.strokeAlignOutside,
          ),
        ),
        child: Row(
          crossAxisAlignment: crossAxisAlignment,
          children: [
            if (showIcon) ...[
              SvgAssetUi(
                alertType.icon,
                height: 20,
                width: 20,
                color: status.iconColor(context),
              ),
              const Gap(12),
            ],
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  TextUi.bodyMedium(
                    title ?? '',
                    span: titleSpan,
                    fontWeight: FontWeight.w500,
                    color: titleColor ?? context.contentSecondary,
                  ),
                  if (actionText != null) ...[
                    const Gap(8),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: ButtonUi.tertiary(
                        text: actionText ?? '',
                        onPressed: action,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            if (onClose != null) ...[
              const Gap(8),
              ButtonPressAnimation(
                onTap: onClose,
                child: SvgAssetUi(
                  AppIcons.close,
                  height: 16,
                  width: 16,
                  color: context.contentTertiary,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class ToastAlertUi extends StatelessWidget {
  const ToastAlertUi({
    required this.text,
    required this.alertType,
    super.key,
  });

  final String text;
  final AlertType alertType;

  @override
  Widget build(BuildContext context) {
    final status = switch (alertType) {
      AlertType.failed => UiStatusEnum.error,
      AlertType.warning => UiStatusEnum.warning,
      AlertType.success => UiStatusEnum.success,
      AlertType.info => UiStatusEnum.info,
    };

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 8,
      ).r,
      decoration: BoxDecoration(
        borderRadius: AppRadius.radiusM.r,
        color: status.bgColor(context),
        border: Border.all(
          color: status.borderColor(context),
          width: 0.5.r,
          strokeAlign: BorderSide.strokeAlignOutside,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SvgAssetUi(
            alertType.icon,
            height: 16,
            width: 16,
            color: status.iconColor(context),
          ),
          const Gap(8),
          Container(
            alignment: Alignment.centerLeft,
            constraints: const BoxConstraints(
              minHeight: 24,
            ).r,
            child: TextUi.bodySmall(
              text,
              fontWeight: FontWeight.w500,
              color: context.contentSecondary,
              height: 1.r,
            ),
          ),
        ],
      ),
    );
  }
}
