import 'package:flutter/services.dart' show TextEditingValue, TextInputFormatter, TextSelection;

class IbanInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final text = newValue.text;
    final oldCursor = newValue.selection.baseOffset;

    // 1) Calculate how many raw chars (A–Z/0–9) were before the old cursor
    var rawBeforeCursor = 0;
    for (var i = 0; i < oldCursor && i < text.length; i++) {
      final c = text[i];
      if (RegExp('[A-Z0-9]').hasMatch(c.toUpperCase())) {
        rawBeforeCursor++;
      }
    }

    // 2) Build the cleaned raw string
    final raw = text.toUpperCase().split('').where((c) => RegExp('[A-Z0-9]').hasMatch(c)).join();

    // 3) Format with spaces every 4 chars
    final buffer = StringBuffer();
    for (var i = 0; i < raw.length; i++) {
      if (i != 0 && i % 4 == 0) buffer.write(' ');
      buffer.write(raw[i]);
    }
    final formatted = buffer.toString();

    // 4) Walk formatted to find new cursor position
    var newOffset = 0;
    var seenRaw = 0;
    for (; newOffset < formatted.length; newOffset++) {
      if (formatted[newOffset] != ' ') {
        seenRaw++;
      }
      if (seenRaw >= rawBeforeCursor) {
        newOffset++; // place cursor just after this character
        break;
      }
    }
    // If we never broke (e.g. cursor was at end), move it to end:
    if (seenRaw < rawBeforeCursor) newOffset = formatted.length;

    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: newOffset),
    );
  }
}
