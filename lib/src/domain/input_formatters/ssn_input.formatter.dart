import 'package:flutter/services.dart' show TextEditingValue, TextInputFormatter, TextSelection;

class SSNInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    final newText = newValue.text;

    // Remove all non-digit characters
    final digitsOnly = newText.replaceAll(RegExp(r'\D'), '');

    // Format the string as `XXX-XX-XXXX`
    final buffer = StringBuffer();
    for (var i = 0; i < digitsOnly.length; i++) {
      if (i == 3 || i == 5) {
        buffer.write('-');
      }
      buffer.write(digitsOnly[i]);
    }

    final formattedText = buffer.toString();

    // Maintain cursor position
    return TextEditingValue(
      text: formattedText,
      selection: TextSelection.collapsed(offset: formattedText.length),
    );
  }
}
