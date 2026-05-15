import 'package:rovvo/src/domain/extensions/string.extensions.dart';

/// Categories for grouping storage access values.
enum StorageAccessGroup {
  /// User profile and personal data
  userData,

  /// Authentication state and security settings
  authentication,

  /// Non-sensitive tokens (FCM, app check)
  tokens,

  /// Encrypted storage for sensitive data
  encrypted,

  /// User preferences (theme, language, UI)
  preferences,

  /// Usage tracking and onboarding state
  usageData,
}

extension StorageAccessGroupExtension on StorageAccessGroup {
  bool get isEncrypted => this == StorageAccessGroup.encrypted;
  String get boxName => name.fromCamelToSnake.toLowerCase();
}
