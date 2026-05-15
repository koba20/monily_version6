import 'package:flutter/foundation.dart' show immutable;

/// A utility class that holds constants for exposing loaded
/// dart environment variables.
/// This class has no constructor and all variables are `static`.
@immutable
abstract class AppEnvVariables {
  /// The base url of our REST API, to which all the requests will be sent.
  /// It is supplied at the time of building the apk or running the app:
  /// ```dart
  /// flutter build apk --debug --dart-define=BASE_URL=www.some_url.com
  /// ```
  /// OR
  /// ```dart
  /// flutter run --dart-define=BASE_URL=www.some_url.com
  /// ```
  ///
  static bool get isProd => apiBaseUrl.contains('.com');

  static const apiBaseUrl = String.fromEnvironment(
    'BASE_URL',
  );

  static const appVersion = String.fromEnvironment(
    'APP_VERSION',
  );

  static const apiVersion = String.fromEnvironment(
    'API_VERSION',
  );
}
