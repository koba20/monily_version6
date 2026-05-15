import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart' show EdgeInsetsExtension, SizeExtension;
import 'package:get/utils.dart';
import 'package:rovvo/src/domain/extensions/extensions.dart';
import 'package:rovvo/src/presentation/global_widgets/number_pad/components/dotted_pin_field.ui.dart';
import 'package:rovvo/src/presentation/global_widgets/number_pad/components/number_btn.ui.dart';
import 'package:rovvo/src/presentation/resources/res.dart';
import 'package:rovvo/src/presentation/widgets.dart';

class NumberPadUi extends StatelessWidget {
  const NumberPadUi({
    required this.onChanged,
    required this.maxLength,
    required this.defaultValue,
    super.key,
    this.isAmountKeyPad = false,
    this.isForAuth = false,
    this.hasDeleteOnLeft = false,
    this.availableBiometricsIsFaceId = false,
    this.isLoading = false,
    this.forgotPin,
    this.onBiometricsButtonTapped,
    this.errorMessage = '',
    this.onCompleted,
  });

  final void Function(String) onChanged;
  final int maxLength;
  final String defaultValue;
  final bool isAmountKeyPad;
  final bool isForAuth;
  final bool hasDeleteOnLeft;
  final bool isLoading;
  final VoidCallback? forgotPin;
  final VoidCallback? onBiometricsButtonTapped;
  final bool availableBiometricsIsFaceId;
  final String errorMessage;
  final VoidCallback? onCompleted;

  void _appendValue(String val) {
    if (defaultValue.length >= maxLength) {
      return;
    }

    HapticFeedback.lightImpact();

    var newValue = defaultValue;

    if (isAmountKeyPad) {
      // prevent "0" prefix
      if (newValue.isEmpty && val == '0') return;

      // "00" edge case when only one remaining slot
      if (val == '00' && maxLength - newValue.length == 1) {
        newValue = '${newValue}0';
      } else {
        newValue = '$newValue$val';
      }
    } else {
      newValue = '$newValue$val';
    }

    // Trim if the user tries to exceed with "00"
    if (newValue.length > maxLength) {
      newValue = newValue.substring(0, maxLength);
    }

    onChanged(newValue);

    if (newValue.length == maxLength) {
      onCompleted?.call();
    }
  }

  void _removeValue() {
    if (defaultValue.isEmpty) return;

    HapticFeedback.lightImpact();
    final newVal = defaultValue.safeSubstring(0, defaultValue.length - 1);

    onChanged(newVal);
  }

  @override
  Widget build(BuildContext context) {
    final leftActionButton = (hasDeleteOnLeft && defaultValue.isNotEmpty)
        ? NumberBtnUi(text: AppIcons.backspace, onTap: _removeValue)
        : isAmountKeyPad
        ? NumberBtnUi(text: '00', onTap: () => _appendValue('00'))
        : (isForAuth && onBiometricsButtonTapped != null && defaultValue.isEmpty)
        ? NumberBtnUi(
            text: availableBiometricsIsFaceId ? AppIcons.faceId : AppIcons.fingerprint,
            onTap: onBiometricsButtonTapped,
          )
        : Container();

    final rightActionButton = !hasDeleteOnLeft && defaultValue.isNotEmpty
        ? NumberBtnUi(
            isDisabled: defaultValue.isEmpty,
            text: AppIcons.backspace,
            onTap: _removeValue,
          )
        : Container();

    final showErrorMessage = errorMessage.isNotEmpty && defaultValue.isNotEmpty;
    final numberPadSpacing = max(64.r, context.height * 0.1) - (showErrorMessage ? 32.r : 0);
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 32).r,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          DottedPinFieldUi(
            length: maxLength,
            value: defaultValue,
            hasError: showErrorMessage,
            isLoading: isLoading,
          ),
          if (showErrorMessage) ...[
            const Gap(16),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                SvgAssetUi(
                  AppIcons.infoOctagon,
                  height: 16,
                  width: 16,
                  color: context.contentNegative,
                ),
                const Gap(4),
                TextUi.bodyMedium(
                  errorMessage,
                  color: context.contentNegative,
                ),
              ],
            ),
          ] else
            ...[],
          SizedBox(
            height: numberPadSpacing,
          ),
          // Number grid
          for (final row in [
            ['1', '2', '3'],
            ['4', '5', '6'],
            ['7', '8', '9'],
          ]) ...[
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                spacing: 12.r,
                children: [
                  for (final n in row) ...[
                    Expanded(
                      child: NumberBtnUi(
                        text: n,
                        onTap: () => _appendValue(n),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
          // Last row
          Row(
            children: [
              Expanded(
                child: AnimatedSwitcher(
                  duration: AppDurations.fast,
                  child: leftActionButton,
                ),
              ),
              const Gap(12),
              Expanded(
                child: NumberBtnUi(
                  text: '0',
                  onTap: () => _appendValue('0'),
                ),
              ),
              const Gap(12),
              Expanded(
                child: AnimatedSwitcher(
                  duration: AppDurations.fast,
                  child: rightActionButton,
                ),
              ),
            ],
          ),

          if (forgotPin != null) ...[
            const Gap(24),
            ButtonUi.tertiary(
              text: 'Forgot your PIN?',
              onPressed: forgotPin,
            ),
          ],
        ],
      ),
    );
  }
}
