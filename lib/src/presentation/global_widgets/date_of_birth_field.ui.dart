import 'package:flutter/cupertino.dart' show CupertinoDatePickerMode;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart'
    show FilteringTextInputFormatter, LengthLimitingTextInputFormatter, TextInputFormatter;
import 'package:flutter_screenutil/flutter_screenutil.dart' show EdgeInsetsExtension;
import 'package:form_builder_validators/form_builder_validators.dart' show FormBuilderValidators;
import 'package:intl/intl.dart' show DateFormat;
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import 'package:rovvo/src/domain/extensions/string.extensions.dart';
import 'package:rovvo/src/presentation/resources/res.dart';
import 'package:rovvo/src/presentation/utility/ui_helpers.utils.dart';
import 'package:rovvo/src/presentation/widgets.dart';

class DatePickerFieldUi extends StatefulWidget {
  const DatePickerFieldUi({
    this.hasIcon = true,
    this.hasHintText = true,
    this.dateOfBirthController,
    super.key,
    this.onDatePicked,
    this.name = 'dateOfBirth',
    this.enabled = true,
    this.dateFormat = 'yyyy-MM-dd',
    this.hintText = 'YYYY-MM-DD',
    this.labelText,
    this.useOnlyDatePicker = false,
    this.minimumYear = 1940,
    this.has16YearsValidation = true,
    this.isRequired = false,
    this.maximumYear,
    this.initialDate,
    this.minimumDate,
    this.maximumDate,
    this.initialValue,
    this.hintStyle,
    this.inputFormatters,
    this.validator,
    this.autovalidateMode = AutovalidateMode.onUserInteraction,
    this.helperText = '',
    this.mode = CupertinoDatePickerMode.date,
    this.isCustom = false,
  });

  final TextEditingController? dateOfBirthController;
  final void Function(String?)? onDatePicked;
  final bool enabled;
  final String dateFormat;
  final String hintText;
  final String? labelText;
  final int? maximumYear;
  final DateTime? minimumDate;
  final DateTime? maximumDate;
  final int minimumYear;
  final String? initialDate;
  final bool useOnlyDatePicker;
  final TextStyle? hintStyle;
  final bool has16YearsValidation;
  final String? initialValue;
  final String helperText;
  final String name;
  final bool isRequired;
  final CupertinoDatePickerMode mode;
  final AutovalidateMode autovalidateMode;
  final String? Function(String?)? validator;
  final bool isCustom;
  final List<TextInputFormatter>? inputFormatters;
  final bool hasIcon;
  final bool hasHintText;

  @override
  State<DatePickerFieldUi> createState() => _DatePickerFieldUiState();
}

class _DatePickerFieldUiState extends State<DatePickerFieldUi> {
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller =
        widget.dateOfBirthController ??
        TextEditingController(
          text: widget.initialValue,
        );
  }

  @override
  void dispose() {
    if (widget.dateOfBirthController == null) {
      _controller.dispose();
    }
    super.dispose();
  }

  void onTap() {
    if (!widget.enabled) {
      //do nothing
      return;
    }
    //show date picker here
    showDatePickerModalPopup(
      context: context,
      dateFormat: widget.dateFormat,
      mode: widget.mode,
      isCustom: widget.isCustom,
      minimumYear: widget.minimumYear,
      initialDate: widget.initialDate,
      maximumDate: widget.maximumDate,
      minimumDate: widget.minimumDate,
      maximumYear: widget.maximumYear ?? (widget.has16YearsValidation ? DateTime.now().year - 18 : null),
      onDatePicked: (date) {
        if (!widget.isCustom) {
          _controller.value = TextEditingValue(
            text: date,
            selection: TextSelection(
              baseOffset: date.length,
              extentOffset: date.length,
            ),
            composing: TextRange(
              start: date.length,
              end: date.length,
            ),
          );
        }
        widget.onDatePicked?.call(date);
      },
    ).then((value) {
      hideOSKeyboard();
    });
  }

  String? checkIfDateIsValid(
    String? value,
  ) {
    try {
      if (value == null || value.isEmpty) {
        return 'Date of birth is required';
      }
      const format = 'yyyy-MM-dd';
      DateFormat(format).parseStrict(value);
      return null;
    } catch (e) {
      return 'Invalid date of birth';
    }
  }

  String? enforce16YearsAgeRestriction(String? value) {
    try {
      if (value != null && value.length > 5) {
        final year = int.parse(value.safeSubstring(0, 4));
        final sixteenYearsAgo = DateTime.now().year - 16;

        if (year > sixteenYearsAgo) {
          //user should be older than 16yrs
          return 'You need to be at least 16 years old to create an account';
        }
      }
      return null;
    } catch (e) {
      return 'Invalid date of birth';
    }
  }

  @override
  Widget build(BuildContext context) {
    final dateOfBirthMaskTextFormatter = MaskTextInputFormatter(
      mask: '####-##-##',
      filter: {'#': RegExp('[0-9]')},
    );

    return TextFieldUi(
      name: widget.name,
      isRequired: widget.isRequired,
      labelText: widget.labelText ?? 'Date of Birth',
      hintText: widget.hasHintText ? widget.hintText : null,
      enabled: widget.enabled,
      helperText: widget.helperText,
      onTap: widget.useOnlyDatePicker ? onTap : null,
      readOnly: widget.useOnlyDatePicker,
      autovalidateMode: widget.autovalidateMode,
      initialValue: widget.initialValue,
      inputFormatters:
          widget.inputFormatters ??
          [
            dateOfBirthMaskTextFormatter,
            FilteringTextInputFormatter.allow(RegExp('[0-9-]')),
            LengthLimitingTextInputFormatter(10),
          ],
      keyboardType: TextInputType.number,
      hintStyle: widget.hintStyle,
      prefixIcon: widget.hasIcon
          ? GestureDetector(
              behavior: HitTestBehavior.translucent,
              onTap: onTap,
              child: Padding(
                padding: const EdgeInsets.only(left: 12, right: 8).r,
                child: SvgAssetUi(
                  AppIcons.blankCalendar,
                  height: 16,
                  width: 16,
                  color: context.contentSecondary,
                ),
              ),
            )
          : null,
      suffixIcon: widget.hasIcon
          ? SvgAssetUi(
              AppIcons.downArrow,
              height: 20,
              width: 20,
              color: widget.enabled ? context.contentPrimary : context.contentDisabled,
            )
          : null,
      controller: _controller,
      validator:
          widget.validator ??
          FormBuilderValidators.compose(
            [
              if (!widget.isCustom) checkIfDateIsValid,
              if (widget.has16YearsValidation) enforce16YearsAgeRestriction,
            ],
          ),
    );
  }
}
