import 'package:rovvo/src/presentation/resources/strings.res.dart';

/// String extension methods.
extension StringExtensions on String {
  /// Convert camelCase to snake_case.
  String get fromCamelToSnake {
    return replaceAllMapped(
      RegExp('([A-Z])'),
      (match) => '_${match.group(1)!.toLowerCase()}',
    ).replaceFirst(RegExp('^_'), '');
  }

  /// Convert snake_case to camelCase.
  String get fromSnakeToCamel {
    return replaceAllMapped(RegExp('_([a-z])'), (match) => match.group(1)!.toUpperCase());
  }

  /// Check if string is a valid email.
  bool get isValidEmail {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(this);
  }

  /// Check if string has minimum length.
  bool hasMinLength(int length) => this.length >= length;

  /// Checks if string has at least one lower case letter matches
  bool hasMinLowerCase({int lowercaseCount = 1}) {
    final pattern = '^(.*?[a-z]){$lowercaseCount,}';
    return contains(RegExp(pattern));
  }

  /// Checks if string has at least one uppercase letter matches
  bool hasMinUppercase({int uppercaseCount = 1}) {
    final pattern = '^(?=.*[A-Z]){$uppercaseCount,}';
    return contains(RegExp(pattern));
  }

  /// Checks if string has at least numericCount numeric character matches
  bool hasMinNumericChar({int numericCount = 1}) {
    final pattern = '^(.*?[0-9]){$numericCount,}';
    return contains(RegExp(pattern));
  }

  /// Checks if string has at least specialCount special character matches
  bool hasMinSpecialChar({int specialCount = 1}) {
    final pattern = '^(.*?[$passwordSupportedSpecialCharRegEx]){$specialCount,}';
    return contains(RegExp(pattern));
  }

  /// Checks if string has an unsupported special character
  bool hasUnsupportedSpecialChar() {
    return contains(RegExp(passwordUnsupportedSpecialCharRegEx));
  }

  String obscureText({
    int leftVisibleChars = 3,
    int rightVisibleChars = 8,
    String obscuringChar = '.',
  }) {
    if (length < leftVisibleChars) {
      return this;
    }
    return '${safeSubstring(0, leftVisibleChars)}${obscuringChar * 3}${safeSubstring(length - rightVisibleChars)}';
  }

  /// Capitalize first letter.
  String get capitalize {
    if (isEmpty) return this;
    return '${this[0].toUpperCase()}${substring(1)}';
  }

  /// Capitalize each word.
  String get capitalizeWords {
    if (isEmpty) return this;
    return split(' ').map((word) => word.capitalize).join(' ');
  }

  /// Remove all whitespace.
  String get removeWhitespace => replaceAll(RegExp(r'\s+'), '');

  /// Truncate string with ellipsis.
  String truncate(int maxLength, {String suffix = '...'}) {
    if (length <= maxLength) return this;
    return '${substring(0, maxLength - suffix.length)}$suffix';
  }

  String get trimExtraSpace => trim().replaceAll(RegExp(r'\s+'), ' ');

  String flagFromISOCode() {
    if (length < 2) {
      return 'assets/svg/countries/NG.svg';
    }

    return 'assets/svg/countries/${substring(0, 2).toUpperCase()}.svg';
  }

  /// Mask string (e.g., for sensitive data).
  String mask({int visibleChars = 4, String maskChar = '*'}) {
    if (length <= visibleChars) return this;
    final masked = maskChar * (length - visibleChars);
    return '$masked${substring(length - visibleChars)}';
  }

  // always use this with 'BricolageGrotesque' font family
  String get getCurrencySymbol {
    const currencySymbols = {
      'USD': '\u0024', // Dollar ($)
      'NGN': '\u20A6', // Naira (₦)
      'EUR': '\u20AC', // Euro (€)
      'GBP': '\u00A3', // Pound (£)
      'JPY': '\u00A5', // Yen (¥)
      'INR': '\u20B9', // Indian Rupee (₹)
      'CNY': '\u00A5', // Chinese Yuan (¥, same as Yen)
      'KRW': '\u20A9', // South Korean Won (₩)
      'RUB': '\u20BD', // Russian Ruble (₽)
      'ZAR': '\u0052', // South African Rand (R)
      'BRL': '\u0052\u0024',
    };

    return currencySymbols[this] ?? this;
  }
}

/// Nullable string extension methods.
extension NullableStringExtensions on String? {
  /// Check if string is null or empty.
  bool get isNullOrEmpty => this == null || this!.isEmpty;

  /// Check if string is not null and not empty.
  bool get isNotNullOrEmpty => !isNullOrEmpty;

  /// Return the string or a default value.
  String orDefault([String defaultValue = '']) => this ?? defaultValue;

  String safeSubstring(int start, [int? end]) {
    if (this == null || this!.isEmpty || start < 0 || start >= this!.length) {
      return '';
    }

    final effectiveEnd = end == null || end > this!.length ? this!.length : end;

    return this!.substring(start, effectiveEnd);
  }
}
