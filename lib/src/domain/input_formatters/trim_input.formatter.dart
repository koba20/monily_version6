import 'package:flutter/services.dart' show TextEditingValue, TextInputFormatter, TextSelection;

class TrimInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final trimmedText = newValue.text.trim();

    // Ensure the selection is within the bounds of the trimmed text
    var selectionIndex = newValue.selection.end;
    if (selectionIndex > trimmedText.length) {
      selectionIndex = trimmedText.length;
    }

    return TextEditingValue(
      text: trimmedText,
      selection: TextSelection.collapsed(offset: selectionIndex),
    );
  }
}
