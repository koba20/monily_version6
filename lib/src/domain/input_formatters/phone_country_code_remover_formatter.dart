import 'package:flutter/services.dart' show TextEditingValue, TextInputFormatter, TextSelection;

class PhoneCountryCodeRemoverFormatter extends TextInputFormatter {
  PhoneCountryCodeRemoverFormatter(this.countryDialCode);
  final String countryDialCode;

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final oldText = oldValue.text;
    final newText = newValue.text;

    final isPaste = (newText.length - oldText.length) > 3;
    if (!isPaste) return newValue;

    var text = newText.trim();
    if (text.startsWith('+')) text = text.substring(1);

    final digitsOnly = text.replaceAll(RegExp(r'\D'), '');
    final dial = countryDialCode.replaceAll(RegExp(r'\D'), '');

    var result = digitsOnly;
    if (digitsOnly.startsWith(dial)) {
      result = digitsOnly.substring(dial.length);
    }

    result = result.replaceFirst(RegExp('^0+'), '');

    return TextEditingValue(
      text: result,
      selection: TextSelection.collapsed(offset: result.length),
    );
  }
}
