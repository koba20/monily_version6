import 'dart:developer' show log;

import 'package:dio/dio.dart';
import 'package:dio_cache_interceptor/dio_cache_interceptor.dart';
import 'package:get/get.dart' show GetxService;
import 'package:rovvo/src/data/data_sources/remote/exceptions/custom_exception.dart';
import 'package:rovvo/src/data/data_sources/remote/interfaces/api_interface.dart';
import 'package:rovvo/src/data/data_sources/remote/providers/dio_service_provider.dart' show DioServiceProvider;
import 'package:rovvo/src/data/data_sources/remote/providers/dio_service_provider.dart';
import 'package:rovvo/src/data/dtos/dto.dart';
import 'package:rovvo/src/domain/utilities/typedefs.dart';

/// A service class implementing methods for basic API requests.
class ApiService extends GetxService implements ApiInterface {
  /// A public constructor that is used to initialize the API service
  /// and setup the underlying [_dioService].
  ApiService(DioServiceProvider dioService) : _dioService = dioService;

  /// An instance of [DioServiceProvider] for network requests
  late final DioServiceProvider _dioService;

  /// An implementation of the base method for requesting a document of data
  /// from the [endpoint].
  /// The response body must be a [Map], else the [converter] fails.
  ///
  /// The [converter] callback is used to **deserialize** the response body
  /// into an object of type [T].
  /// The callback is executed on the response `body`.
  /// [T] is usually set to a `Model`.
  ///
  /// [queryParams] holds any query parameters for the request.
  ///
  /// [cancelToken] is used to cancel the request pre-maturely. If null,
  /// the **default** [cancelToken] inside [DioServiceProvider] is used.
  ///
  /// [requiresAccessToken] is used to decide if a token will be inserted
  /// in the **headers** of the request using an `ApiInterceptor`.
  /// The default value is `true`.
  @override
  Future<T> getDocumentData<T>({
    required String endpoint,
    required T Function(BaseDto response) converter,
    JSON? queryParams,
    CancelToken? cancelToken,
    CachePolicy? cachePolicy,
    Duration? cacheAge,
    bool requiresAccessToken = true,
    JSON? headers,
  }) async {
    BaseDto response;
    try {
      // Entire map of response
      response = await _dioService.get(
        endpoint: endpoint,
        queryParams: queryParams,
        cacheOptions: _dioService.globalCacheOptions?.copyWith(
          policy: cachePolicy,
          maxStale: cacheAge != null ? Nullable(cacheAge) : null,
        ),
        options: Options(
          headers: headers,
          extra: <String, Object?>{
            'requiresAccessToken': requiresAccessToken,
          },
        ),
        cancelToken: cancelToken,
      );
    } on Exception catch (ex) {
      throw CustomException.fromDioException(ex);
    }

    try {
      // Returning the deserialized object
      return converter(response);
    } on Exception catch (ex, s) {
      throw CustomException.fromParsingException(ex, s);
    }
  }

  /// An implementation of the base method for inserting [data] at
  /// the [endpoint].
  /// The response body must be a [Map], else the [converter] fails.
  ///
  /// The [data] contains body for the request.
  ///
  /// The [converter] callback is used to **deserialize** the [BaseDto]
  /// into an object of type [T].
  /// The callback is executed on the response.
  ///
  /// [cancelToken] is used to cancel the request pre-maturely. If null,
  /// the **default** [cancelToken] inside [DioServiceProvider] is used.
  ///
  /// [requiresAccessToken] is used to decide if a token will be inserted
  /// in the **headers** of the request using an `ApiInterceptor`.
  /// The default value is `true`.
  @override
  Future<T> sendData<T>({
    required String endpoint,
    required T Function(BaseDto response) converter,
    JSON data = const {},
    CancelToken? cancelToken,
    bool requiresAccessToken = true,
    JSON? headers,
  }) async {
    BaseDto response;

    try {
      // Entire map of response
      response = await _dioService.post(
        endpoint: endpoint,
        data: data,
        options: Options(
          headers: headers,
          extra: <String, Object?>{
            'requiresAccessToken': requiresAccessToken,
          },
        ),
        cancelToken: cancelToken,
      );
    } on Exception catch (ex) {
      throw CustomException.fromDioException(ex);
    }

    try {
      // Returning the serialized object
      return converter(response);
    } on Exception catch (ex, s) {
      throw CustomException.fromParsingException(ex, s);
    }
  }

  /// An implementation of the base method for inserting `formdata` at
  /// the `endpoint`.
  /// The response body must be a [Map], else the [converter] fails.
  ///
  /// The `formdata` contains body for the request.
  ///
  /// The [converter] callback is used to **deserialize** the [BaseDto]
  /// into an object of type [T].
  /// The callback is executed on the response.
  ///
  /// [cancelToken] is used to cancel the request pre-maturely. If null,
  /// the **default** [cancelToken] inside [DioServiceProvider] is used.
  ///
  /// [requiresAccessToken] is used to decide if a token will be inserted
  /// in the **headers** of the request using an `ApiInterceptor`.
  /// The default value is `true`.
  @override
  Future<T> sendMultipartFormData<T>({
    required String endpoint,
    required FormData formData,
    required T Function(BaseDto response) converter,
    CancelToken? cancelToken,
    bool requiresAccessToken = true,
  }) async {
    BaseDto response;

    try {
      // Entire map of response
      response = await _dioService.postMultipart(
        endpoint: endpoint,
        data: formData,
        options: Options(
          headers: <String, String>{
            'Content-Type': 'multipart/form-data',
          },
          contentType: 'multipart/form-data',
          extra: <String, Object?>{
            'requiresAccessToken': requiresAccessToken,
          },
        ),
        cancelToken: cancelToken,
      );
    } on Exception catch (ex) {
      throw CustomException.fromDioException(ex);
    }

    try {
      // Returning the serialized object
      return converter(response);
    } on Exception catch (ex, s) {
      throw CustomException.fromParsingException(ex, s);
    }
  }

  /// An implementation of the base method for updating [data]
  /// at the [endpoint].
  /// The response body must be a [Map], else the [converter] fails.
  ///
  /// The [data] contains body for the request.
  ///
  /// The [converter] callback is used to **deserialize** the [BaseDto]
  /// into an object of type [T].
  /// The callback is executed on the response.
  ///
  /// [cancelToken] is used to cancel the request pre-maturely. If null,
  /// the **default** [cancelToken] inside [DioServiceProvider] is used.
  ///
  /// [requiresAccessToken] is used to decide if a token will be inserted
  /// in the **headers** of the request using an `ApiInterceptor`.
  /// The default value is `true`.
  @override
  Future<T> updateData<T>({
    required String endpoint,
    required JSON data,
    required T Function(BaseDto response) converter,
    CancelToken? cancelToken,
    bool requiresAccessToken = true,
  }) async {
    BaseDto response;

    try {
      // Entire map of response
      response = await _dioService.put(
        endpoint: endpoint,
        data: data,
        options: Options(
          extra: <String, Object?>{
            'requiresAccessToken': requiresAccessToken,
          },
        ),
        cancelToken: cancelToken,
      );
    } on Exception catch (ex) {
      throw CustomException.fromDioException(ex);
    }

    try {
      // Returning the serialized object
      return converter(response);
    } on Exception catch (ex, s) {
      throw CustomException.fromParsingException(ex, s);
    }
  }

  /// An implementation of the base method for updating [data]
  /// at the [endpoint].
  /// The response body must be a [Map], else the [converter] fails.
  ///
  /// The [data] contains body for the request.
  ///
  /// The [converter] callback is used to **deserialize** the [BaseDto]
  /// into an object of type [T].
  /// The callback is executed on the response.
  ///
  /// [cancelToken] is used to cancel the request pre-maturely. If null,
  /// the **default** [cancelToken] inside [DioServiceProvider] is used.
  ///
  /// [requiresAccessToken] is used to decide if a token will be inserted
  /// in the **headers** of the request using an `ApiInterceptor`.
  /// The default value is `true`.
  @override
  Future<T> patchUpdateData<T>({
    required String endpoint,
    required T Function(BaseDto response) converter,
    JSON? data,
    JSON? queryParams,
    JSON? headers,
    CancelToken? cancelToken,
    bool requiresAccessToken = true,
  }) async {
    BaseDto response;

    try {
      // Entire map of response
      response = await _dioService.patch(
        endpoint: endpoint,
        queryParams: queryParams,
        data: data,
        options: Options(
          extra: <String, Object?>{
            'requiresAccessToken': requiresAccessToken,
          },
          headers: headers,
        ),
        cancelToken: cancelToken,
      );
    } on Exception catch (ex, s) {
      log(ex.toString(), stackTrace: s);
      throw CustomException.fromDioException(ex);
    }

    try {
      // Returning the serialized object
      return converter(response);
    } on Exception catch (ex, s) {
      throw CustomException.fromParsingException(ex, s);
    }
  }

  /// An implementation of the base method for deleting [data]
  /// at the [endpoint].
  /// The response body must be a [Map], else the [converter] fails.
  ///
  /// The [data] contains body for the request.
  ///
  /// The [converter] callback is used to **deserialize** the [BaseDto]
  /// into an object of type [T].
  /// The callback is executed on the response.
  ///
  /// [cancelToken] is used to cancel the request pre-maturely. If null,
  /// the **default** [cancelToken] inside [DioServiceProvider] is used.
  ///
  /// [requiresAccessToken] is used to decide if a token will be inserted
  /// in the **headers** of the request using an `ApiInterceptor`.
  /// The default value is `true`.
  @override
  Future<T> deleteData<T>({
    required String endpoint,
    required T Function(BaseDto response) converter,
    JSON? data,
    CancelToken? cancelToken,
    bool requiresAccessToken = true,
  }) async {
    BaseDto response;

    try {
      // Entire map of response
      response = await _dioService.delete(
        endpoint: endpoint,
        data: data,
        options: Options(
          extra: <String, Object?>{
            'requiresAccessToken': requiresAccessToken,
          },
        ),
        cancelToken: cancelToken,
      );
    } on Exception catch (ex) {
      throw CustomException.fromDioException(ex);
    }

    try {
      // Returning the serialized object
      return converter(response);
    } on Exception catch (ex, s) {
      throw CustomException.fromParsingException(ex, s);
    }
  }

  /// An implementation of the base method for cancelling
  /// requests pre-maturely using the [cancelToken].
  ///
  /// If null, the **default** [cancelToken] inside [DioServiceProvider] is used.
  @override
  void cancelRequests({CancelToken? cancelToken}) {
    _dioService.cancelRequests(cancelToken: cancelToken);
  }
}
