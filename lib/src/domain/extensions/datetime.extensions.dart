/// DateTime extension methods.
extension DateTimeExtensions on DateTime {
  /// Check if date is today.
  bool get isToday {
    final now = DateTime.now();
    return year == now.year && month == now.month && day == now.day;
  }

  /// Check if date is yesterday.
  bool get isYesterday {
    final yesterday = DateTime.now().subtract(const Duration(days: 1));
    return year == yesterday.year && month == yesterday.month && day == yesterday.day;
  }

  /// Check if date is in the past.
  bool get isPast => isBefore(DateTime.now());

  /// Check if date is in the future.
  bool get isFuture => isAfter(DateTime.now());

  /// Get start of day.
  DateTime get startOfDay => DateTime(year, month, day);

  /// Get end of day.
  DateTime get endOfDay => DateTime(year, month, day, 23, 59, 59, 999);

  /// Format as relative time (e.g., "2 hours ago").
  String get timeAgo {
    final now = DateTime.now();
    final difference = now.difference(this);

    if (difference.inDays > 365) {
      final years = (difference.inDays / 365).floor();
      return '$years ${years == 1 ? 'year' : 'years'} ago';
    } else if (difference.inDays > 30) {
      final months = (difference.inDays / 30).floor();
      return '$months ${months == 1 ? 'month' : 'months'} ago';
    } else if (difference.inDays > 0) {
      return '${difference.inDays} ${difference.inDays == 1 ? 'day' : 'days'} ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours} ${difference.inHours == 1 ? 'hour' : 'hours'} ago';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes} ${difference.inMinutes == 1 ? 'minute' : 'minutes'} ago';
    } else {
      return 'Just now';
    }
  }
}

/// Nullable DateTime extension methods.
extension NullableDateTimeExtensions on DateTime? {
  /// Check if date is null.
  bool get isNull => this == null;

  /// Return the date or current time.
  DateTime orNow() => this ?? DateTime.now();
}
