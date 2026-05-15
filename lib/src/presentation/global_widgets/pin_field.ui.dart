import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart' show SizeExtension;
import 'package:pinput/pinput.dart';
import 'package:rovvo/src/domain/extensions/extensions.dart';
import 'package:rovvo/src/presentation/resources/res.dart';
import 'package:rovvo/src/presentation/widgets.dart';

class PinFieldUi extends StatelessWidget {
  const PinFieldUi({
    required this.onCompleted,
    required this.controller,
    super.key,
    this.length = 4,
    this.validator,
    this.textAlign,
    this.title,
    this.onChanged,
  });

  final ValueChanged<String> onCompleted;
  final int length;
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final String? title;
  final TextAlign? textAlign;
  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) {
    final defaultPinTheme = PinTheme(
      width: 48.r,
      height: 48.r,
      textStyle: AppTypography.labelLarge.copyWith(
        color: context.contentPrimary,
        fontSize: 16.normalizeFontSize(context),
      ),
      decoration: BoxDecoration(
        color: context.surfaceL1,
        borderRadius: AppRadius.radiusS,
        border: Border.all(
          width: 0.5.r,
          color: context.borderTertiary,
        ),
      ),
    );

    return Pinput(
      length: length,
      autofocus: true,
      mainAxisAlignment: MainAxisAlignment.start,
      separatorBuilder: (index) => const Gap(4),
      defaultPinTheme: defaultPinTheme,
      controller: controller,
      validator: validator,
      onCompleted: onCompleted,
      onChanged: onChanged,
      cursor: Container(
        width: 1.r,
        height: 20.r,
        color: context.contentPrimary,
      ),
      errorPinTheme: defaultPinTheme.copyDecorationWith(
        border: Border.all(
          width: 1.r,
          color: context.borderNegative,
        ),
      ),
      focusedPinTheme: defaultPinTheme.copyDecorationWith(
        border: Border.all(
          width: 1.r,
          color: context.borderBrand,
        ),
      ),
      submittedPinTheme: defaultPinTheme.copyDecorationWith(
        border: Border.all(
          width: 0.5.r,
          color: context.borderBrand,
        ),
      ),
    );
  }
}
