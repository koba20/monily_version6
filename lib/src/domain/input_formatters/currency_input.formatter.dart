import 'package:flutter/services.dart' show TextEditingValue, TextInputFormatter, TextSelection;

class CurrencyInputFormatter extends TextInputFormatter {
  CurrencyInputFormatter({this.fractionalDigits = 2});

  final int fractionalDigits;
  static const thousandSeparator = ',';
  static const decimalSeparator = '.';

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final raw = newValue.text;
    final oldCursor = newValue.selection.baseOffset;

    var targetRawIndex = 0;
    for (var i = 0; i < raw.length && i < oldCursor; i++) {
      final c = raw.codeUnitAt(i);
      if ((c >= 48 && c <= 57) || c == decimalSeparator.codeUnitAt(0)) {
        targetRawIndex++;
      }
    }

    final cleanBuf = StringBuffer();
    var dotSeen = false;
    for (var i = 0; i < raw.length; i++) {
      final c = raw[i];
      if (c == decimalSeparator && !dotSeen) {
        cleanBuf.write(c);
        dotSeen = true;
      } else if (c.codeUnitAt(0) >= 48 && c.codeUnitAt(0) <= 57) {
        cleanBuf.write(c);
      }
    }
    var cleaned = cleanBuf.toString();

    if (cleaned.isEmpty) {
      return const TextEditingValue(selection: TextSelection.collapsed(offset: 0));
    }

    if (cleaned[0] == decimalSeparator) {
      cleaned = '0$cleaned';
      targetRawIndex++;
      dotSeen = true;
    }

    final dotPos = cleaned.indexOf(decimalSeparator);
    var intPart = dotPos == -1 ? cleaned : cleaned.substring(0, dotPos);
    var fracPart = dotPos == -1 ? '' : cleaned.substring(dotPos + 1);

    intPart = intPart.replaceFirst(RegExp('^0+'), '');
    if (intPart.isEmpty) intPart = '0';

    if (fracPart.length > fractionalDigits) {
      fracPart = fracPart.substring(0, fractionalDigits);
    }

    final fmtIntBuf = StringBuffer();
    var count = 0;
    for (var i = intPart.length - 1; i >= 0; i--) {
      fmtIntBuf.write(intPart[i]);
      count++;
      if (count % 3 == 0 && i != 0) fmtIntBuf.write(thousandSeparator);
    }
    final formattedInt = fmtIntBuf.toString().split('').reversed.join();

    final formatted = dotSeen ? '$formattedInt$decimalSeparator$fracPart' : formattedInt;

    var seenRaw = 0;
    var newCursor = 0;
    while (newCursor < formatted.length && seenRaw < targetRawIndex) {
      final ch = formatted[newCursor];
      if ((ch.codeUnitAt(0) >= 48 && ch.codeUnitAt(0) <= 57) || ch == decimalSeparator) {
        seenRaw++;
      }
      newCursor++;
    }

    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: newCursor),
    );
  }
}
