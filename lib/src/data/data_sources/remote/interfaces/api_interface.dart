import 'package:dio/dio.dart' show CancelToken, FormData;
import 'package:rovvo/src/data/dtos/base/base.dto.dart';
import 'package:rovvo/src/domain/utilities/typedefs.dart' show JSON;

/// A base class containing methods for basic API functionality.
///
/// Should be implemented by any service class that wishes to interact
/// with an API.
abstract class ApiInterface {
  /// Abstract const constructor. This constructor enables subclasses
  /// to provide const constructors so that they can be used in
  /// const expressions.
  const ApiInterface();

  Future<T> getDocumentData<T>({
    required String endpoint,
    required T Function(BaseDto responseBody) converter,
    JSON? queryParams,
    CancelToken? cancelToken,
    bool requiresAccessToken = true,
  });

  Future<T> sendData<T>({
    required String endpoint,
    required JSON data,
    required T Function(BaseDto response) converter,
    CancelToken? cancelToken,
    bool requiresAccessToken = true,
  });

  Future<T> sendMultipartFormData<T>({
    required String endpoint,
    required FormData formData,
    required T Function(BaseDto response) converter,
    CancelToken? cancelToken,
    bool requiresAccessToken = true,
  });

  Future<T> updateData<T>({
    required String endpoint,
    required JSON data,
    required T Function(BaseDto response) converter,
    CancelToken? cancelToken,
    bool requiresAccessToken = true,
  });

  Future<T> patchUpdateData<T>({
    required String endpoint,
    required JSON data,
    required T Function(BaseDto response) converter,
    CancelToken? cancelToken,
    bool requiresAccessToken = true,
  });

  Future<T> deleteData<T>({
    required String endpoint,
    required T Function(BaseDto response) converter,
    JSON? data,
    CancelToken? cancelToken,
    bool requiresAccessToken = true,
  });

  void cancelRequests({CancelToken? cancelToken});
}
