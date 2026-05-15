import 'package:flutter/material.dart';
import 'package:flutter_multi_formatter/formatters/phone_input_formatter.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart'
    show BorderRadiusExtension, EdgeInsetsExtension, SizeExtension;
import 'package:rovvo/src/data/dummy/countries.dummy.dart';
import 'package:rovvo/src/domain/extensions/extensions.dart';
import 'package:rovvo/src/domain/input_formatters/formatters.dart';
import 'package:rovvo/src/presentation/resources/res.dart';
import 'package:rovvo/src/presentation/widgets.dart';

class PhoneFieldUi extends StatefulWidget {
  const PhoneFieldUi({
    required this.controller,
    super.key,
    this.onChanged,
    this.focusNode,
    this.onTap,
    this.autovalidateMode,
    this.initialValue,
    this.name,
    this.onCountrySelected,
    this.autofocus = false,
    this.enabled = true,
    this.labelText,
    this.isRequired = false,
    this.selectedCountry = nigerianDummyCountry,
    this.helperText = '',
    this.canSelectCountry = true,
    this.suggestedCountryIsoCode,
  });

  final TextEditingController controller;
  final ValueChanged<String?>? onChanged;
  final FocusNode? focusNode;
  final VoidCallback? onTap;
  final bool autofocus;
  final bool enabled;
  final String? initialValue;
  final String? labelText;
  final String? name;
  final AutovalidateMode? autovalidateMode;
  final String helperText;
  final Country selectedCountry;
  final void Function(Country)? onCountrySelected;
  final bool canSelectCountry;
  final bool isRequired;
  final String? suggestedCountryIsoCode;

  @override
  State<PhoneFieldUi> createState() => _PhoneFieldUiState();
}

class _PhoneFieldUiState extends State<PhoneFieldUi> {
  late FocusNode _focusNode;
  final _hasError = ValueNotifier<bool>(false);

  @override
  void initState() {
    super.initState();
    _focusNode = widget.focusNode ?? FocusNode();
  }

  @override
  void dispose() {
    if (widget.focusNode == null) {
      _focusNode.dispose();
    }
    super.dispose();
  }

  String? get countryPhoneNumberMask {
    return PhoneCodes.getPhoneCountryDataByCountryCode(
      widget.selectedCountry.code,
    )?.getCorrectMask(widget.selectedCountry.code).replaceFirst('0', '8');
  }

  String? _phoneFieldValidator(String? phoneNumber) {
    if (phoneNumber == null || phoneNumber.trim().isEmpty) {
      return 'Phone number is required';
    }

    if (phoneNumber.isNotEmpty) {
      if (phoneNumber.replaceAll(RegExp(r'\D'), '').startsWith('0') &&
          !countriesWithLeadingZeroInIntlFormat.contains(widget.selectedCountry.code)) {
        // flag countries whose phone numbers shouldn't start with 0
        return 'Phone number should not start with 0';
      }

      if (!isPhoneValid(
        phoneNumber,
        defaultCountryCode: widget.selectedCountry.code,
      )) {
        final phoneNumberLength = countryPhoneNumberMask
            ?.replaceAll(RegExp(r'\D'), '') // replace all non digit in mask
            .length;

        final altMasks = PhoneCodes.getPhoneCountryDataByCountryCode(widget.selectedCountry.code)?.altMasks ?? [];

        return phoneNumberLength == null
            ? null
            : altMasks.length > 2
            ? 'Invalid phone number'
            : 'Phone number must be $phoneNumberLength digits${(altMasks.isEmpty
                      ? ''
                      : altMasks.length == 2
                      ? ', '
                      : ' or ') + altMasks.map((e) => e.replaceAll(RegExp(r'\D'), '').length).join(' or ')}';
      }
    }

    return null;
  }

  @override
  Widget build(BuildContext context) {
    final labelText = widget.labelText ?? 'Phone number';
    final flagPath = widget.selectedCountry.code.flagFromISOCode();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextFieldLabelUi(
          labelText: labelText,
          isRequired: widget.isRequired,
          enabled: widget.enabled,
        ),
        const Gap(8),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GestureDetector(
              behavior: HitTestBehavior.translucent,
              onTap: () {
                if (widget.enabled && widget.canSelectCountry) {
                  // showCountryPickerModal(
                  //   suggestedCountryIsoCode: widget.suggestedCountryIsoCode,
                  //   selectedCountry: widget.selectedCountry,
                  //   showDialCode: true,
                  //   modalTitle: 'Select a country',
                  //   onCountrySelected: (country) {
                  //     widget.controller.clear();
                  //     widget.onCountrySelected?.call(country);
                  //   },
                  // );
                }
              },
              child: Container(
                height: 48.r,
                padding: EdgeInsets.only(
                  left: 16,
                  right: widget.canSelectCountry ? 12 : 16,
                ).r,
                decoration: BoxDecoration(
                  borderRadius: AppRadius.radiusM.r,
                  color: widget.enabled ? context.surfaceL1 : context.backgroundDisabled,
                  border: Border.all(
                    width: 0.5.r,
                    color: widget.enabled ? context.borderTertiary : context.borderDisabled,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SvgAssetUi(
                      flagPath,
                      height: 16,
                      width: 16,
                    ),
                    const Gap(8),
                    TextUi.bodyLarge(
                      widget.selectedCountry.code,
                      textAlign: TextAlign.center,
                      color: context.contentSecondary,
                    ),
                    if (widget.canSelectCountry) ...[
                      const Gap(8),
                      SvgAssetUi(
                        AppIcons.downArrow,
                        height: 20,
                        width: 20,
                        color: context.contentTertiary,
                      ),
                    ],
                  ],
                ),
              ),
            ),
            const Gap(8),
            Expanded(
              child: TextFieldUi(
                name: widget.name,
                isRequired: widget.isRequired,
                hintText: countryPhoneNumberMask ?? '800 000 0000',
                controller: widget.controller,
                focusNode: _focusNode,
                onTap: widget.onTap,
                keyboardType: TextInputType.phone,
                autovalidateMode: widget.autovalidateMode ?? AutovalidateMode.disabled,
                autofocus: widget.autofocus,
                enabled: widget.enabled,
                onChanged: widget.onChanged,
                initialValue: widget.initialValue,
                autofillHints: const [
                  AutofillHints.telephoneNumber,
                  AutofillHints.telephoneNumberLocal,
                  AutofillHints.telephoneNumberNational,
                ],
                inputFormatters: [
                  PhoneCountryCodeRemoverFormatter(
                    widget.selectedCountry.dialCode,
                  ),
                  PhoneInputFormatter(
                    shouldCorrectNumber: false,
                    defaultCountryCode: widget.selectedCountry.code,
                  ),
                ],
                valueTransformer: (phoneNumber) {
                  return phoneNumber?.replaceAll(RegExp(r'\D'), '');
                },
                validator: (phoneNumber) {
                  final error = _phoneFieldValidator(phoneNumber);
                  _hasError.value = error != null;
                  return error;
                },
                prefixIcon: Padding(
                  padding: const EdgeInsets.only(left: 12).r,
                  child: ListenableBuilder(
                    listenable: Listenable.merge([
                      _focusNode,
                      widget.controller,
                      _hasError,
                    ]),
                    builder: (context, child) {
                      final hasEnteredText = widget.controller.text.trim().isNotEmpty;

                      return TextUi.bodyMedium(
                        '+${widget.selectedCountry.dialCode} ',
                        textAlign: TextAlign.center,
                        fontWeight: widget.enabled && hasEnteredText ? FontWeight.w500 : FontWeight.w400,
                        color: widget.enabled
                            ? hasEnteredText
                                  ? context.contentPrimary
                                  : context.contentTertiary
                            : context.contentDisabled,
                      );
                    },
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
