import 'package:flutter/services.dart' show TextEditingValue, TextInputFormatter;

class PercentageInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final newText = newValue.text;

    // If the new text is empty, return it as is
    if (newText.isEmpty) {
      return newValue.copyWith(text: '');
    }

    // Remove any non-digit characters
    final digitsOnly = newText.replaceAll(RegExp(r'\D'), '');

    // Convert to integer to remove leading zeros
    final percentage = (int.tryParse(digitsOnly) ?? 1).toString();

    // Calculate the new selection offset
    final newSelection = newValue.selection.copyWith(
      baseOffset: percentage.length,
      extentOffset: percentage.length,
    );

    return TextEditingValue(
      text: percentage,
      selection: newSelection,
    );
  }
}
