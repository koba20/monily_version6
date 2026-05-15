import 'package:flutter/services.dart' show TextEditingValue, TextInputFormatter, TextSelection;

class NGNPhoneInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    // If the new value is empty, return it as is
    if (newValue.text.isEmpty) {
      return newValue;
    }

    // Add '0' at the start if it's not already there
    var updatedText = newValue.text;
    if (!updatedText.startsWith('0')) {
      updatedText = '0$updatedText';
    }

    // Adjust the selection offset accordingly
    return newValue.copyWith(
      text: updatedText,
      selection: TextSelection.collapsed(offset: updatedText.length),
    );
  }
}
