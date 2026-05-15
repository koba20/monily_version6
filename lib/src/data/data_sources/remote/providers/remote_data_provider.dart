import 'dart:async' show Future;

import 'package:rovvo/src/domain/utilities/typedefs.dart' show JSON;

/// An abstract service provider class that defines the contract for HTTP operations.
///
/// This class should be implemented by any service class that handles
/// network requests (e.g., Dio, http package, Firestore, etc.).
///
/// All methods return a generic type [R] to allow flexibility in response types.
abstract class RemoteDataProvider<R> {
  /// Abstract const constructor. This constructor enables subclasses
  /// to provide const constructors so that they can be used in
  /// const expressions.
  const RemoteDataProvider();

  /// Sends a `GET` request to the [endpoint].
  ///
  /// [queryParams] holds any query parameters for the request.
  ///
  /// [headers] contains any custom headers for the request.
  Future<R> get({
    required String endpoint,
    JSON? queryParams,
    JSON? headers,
  });

  /// Sends a `POST` request to the [endpoint].
  ///
  /// The [data] contains body for the request.
  ///
  /// [headers] contains any custom headers for the request.
  Future<R> post({
    required String endpoint,
    JSON? data,
    JSON? headers,
  });

  /// Sends a `PUT` request to the [endpoint].
  ///
  /// The [data] contains body for the request.
  ///
  /// [headers] contains any custom headers for the request.
  Future<R> put({
    required String endpoint,
    JSON? data,
    JSON? headers,
  });

  /// Sends a `PATCH` request to the [endpoint].
  ///
  /// The [data] contains body for the request.
  ///
  /// [queryParams] holds any query parameters for the request.
  ///
  /// [headers] contains any custom headers for the request.
  Future<R> patch({
    required String endpoint,
    JSON? data,
    JSON? queryParams,
    JSON? headers,
  });

  /// Sends a `DELETE` request to the [endpoint].
  ///
  /// The [data] contains body for the request.
  ///
  /// [headers] contains any custom headers for the request.
  Future<R> delete({
    required String endpoint,
    JSON? data,
    JSON? headers,
  });
}
