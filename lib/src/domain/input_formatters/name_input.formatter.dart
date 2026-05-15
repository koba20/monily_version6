import 'package:flutter/services.dart' show TextEditingValue, TextInputFormatter;
import 'package:rovvo/src/presentation/resources/strings.res.dart' show nameRegEx;

class NameInputFormatter extends TextInputFormatter {
  final _regex = RegExp(nameRegEx, unicode: true);

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final newText = newValue.text;

    // Allow empty string
    if (newText.isEmpty) {
      return newValue;
    }

    // Special characters that cannot be duplicated
    final specialChars = {' ', '-', "'", '.'};

    final normalizedText = newText.replaceAll(RegExp('[‘’]'), "'");

    // Check each character
    for (var i = 0; i < normalizedText.length; i++) {
      final char = normalizedText[i];

      // Check if character is valid
      if (!_regex.hasMatch(char)) {
        return oldValue;
      }

      // Check for consecutive duplicates
      if (i > 0 && normalizedText[i] == normalizedText[i - 1] && specialChars.contains(normalizedText[i])) {
        return oldValue;
      }
    }

    return newValue;
  }
}
