import 'dart:async' show Future;
import 'dart:io' show HttpClient, Platform;

import 'package:dio/dio.dart';
import 'package:dio/io.dart' show IOHttpClientAdapter;
import 'package:dio_cache_interceptor/dio_cache_interceptor.dart';
import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:get/get.dart' show GetStringUtils;
import 'package:native_dio_adapter/native_dio_adapter.dart';
import 'package:rovvo/src/data/data_sources/remote/exceptions/custom_exception.dart' show CustomException;
import 'package:rovvo/src/data/data_sources/remote/interceptors/api_interceptor.dart';
import 'package:rovvo/src/data/data_sources/remote/interceptors/logging_interceptor.dart';
import 'package:rovvo/src/data/data_sources/remote/interceptors/refresh_token_interceptor.dart';
import 'package:rovvo/src/data/data_sources/remote/providers/remote_data_provider.dart';
import 'package:rovvo/src/data/dtos/base/base.dto.dart';
import 'package:rovvo/src/domain/utilities/env_variables.util.dart';
import 'package:rovvo/src/domain/utilities/typedefs.dart' show JSON;

Dio get detachedDioInstance => Dio()..interceptors.addAll([LoggingInterceptor()]);

/// Default [DioServiceProvider] instance with standard API configuration.
DioServiceProvider get defaultDioServiceProvider => DioServiceProviderFactory.create(
  baseUrl: '${AppEnvVariables.apiBaseUrl}/v${AppEnvVariables.apiVersion}',
);

/// Factory for creating [DioServiceProvider] instances with customizable configuration.
class DioServiceProviderFactory {
  DioServiceProviderFactory._();

  /// Creates a [DioServiceProvider] with the specified configuration.
  ///
  /// [baseUrl] - The base URL for API requests. Defaults to empty string if not provided.
  /// [interceptors] - Custom interceptors to use. If null, uses default interceptors.
  /// [includeDefaultInterceptors] - Whether to include default interceptors when custom
  ///   interceptors are provided. If true, default interceptors run first, then custom.
  ///   Defaults to false.
  /// [enableCaching] - Whether to enable response caching. Defaults to true.
  /// [connectTimeout] - Connection timeout duration. Defaults to 60 seconds.
  /// [receiveTimeout] - Response receive timeout duration. Defaults to 60 seconds.
  /// [sendTimeout] - Request send timeout duration. Defaults to 60 seconds.
  static DioServiceProvider create({
    String? baseUrl,
    List<Interceptor>? interceptors,
    bool includeDefaultInterceptors = false,
    bool enableCaching = true,
    Duration connectTimeout = const Duration(seconds: 60),
    Duration receiveTimeout = const Duration(seconds: 60),
    Duration sendTimeout = const Duration(seconds: 60),
  }) {
    final baseOptions = BaseOptions(
      baseUrl: baseUrl ?? '',
      connectTimeout: connectTimeout,
      receiveTimeout: receiveTimeout,
      sendTimeout: sendTimeout,
    );

    final cacheOptions = CacheOptions(
      policy: CachePolicy.noCache, // Bcz we force cache on-demand in repositories
      maxStale: const Duration(minutes: 5), // Duration for which cache is valid
      store: MemCacheStore(
        maxSize: 10485760,
        maxEntrySize: 1048576,
      ),
    );

    final userAgent =
        'Rovvo${AppEnvVariables.isProd ? '' : ' Dev'}-${Platform.operatingSystem.capitalize}-${AppEnvVariables.appVersion}, API v${AppEnvVariables.apiVersion}}';
    const maxCacheSize = 2 * 1024 * 1024;

    final dio = Dio(baseOptions)
      ..httpClientAdapter = Platform.isAndroid
          ? NativeAdapter(
              createCronetEngine: () {
                return CronetEngine.build(
                  cacheMode: CacheMode.memory,
                  cacheMaxSize: maxCacheSize,
                  userAgent: userAgent,
                  enableBrotli: true,
                  enableHttp2: true,
                  enableQuic: true,
                  enablePublicKeyPinningBypassForLocalTrustAnchors: false,
                );
              },
            )
          : IOHttpClientAdapter(
              createHttpClient: () {
                final client = HttpClient()
                  ..idleTimeout = const Duration(seconds: 3)
                  ..userAgent = userAgent;

                return client;
              },
            );

    final defaultInterceptors = [
      // Order of interceptors very important
      RefreshTokenInterceptor(),
      if (kDebugMode) LoggingInterceptor(),
      ApiInterceptor(),
      if (enableCaching) DioCacheInterceptor(options: cacheOptions),
    ];

    final effectiveInterceptors = interceptors != null
        ? includeDefaultInterceptors
              ? [...defaultInterceptors, ...interceptors]
              : interceptors
        : defaultInterceptors;

    return DioServiceProvider(
      dioClient: dio,
      globalCacheOptions: enableCaching ? cacheOptions : null,
      interceptors: effectiveInterceptors,
    );
  }

  /// Creates a minimal [DioServiceProvider] without authentication or server check interceptors.
  ///
  /// Useful for public endpoints that don't require auth tokens or server status checks.
  static DioServiceProvider createPublic({
    String? baseUrl,
    bool enableCaching = true,
  }) {
    return create(
      baseUrl: baseUrl,
      interceptors: [
        if (kDebugMode) LoggingInterceptor(),
        ApiInterceptor(),
      ],
      enableCaching: enableCaching,
    );
  }

  /// Creates a [DioServiceProvider] for external APIs with a different base URL.
  ///
  /// Uses minimal interceptors suitable for third-party services.
  /// Caching is disabled by default since external APIs don't use our cache store.
  static DioServiceProvider createExternal({
    required String baseUrl,
    List<Interceptor>? additionalInterceptors,
    bool enableCaching = false,
  }) {
    return create(
      baseUrl: baseUrl,
      enableCaching: enableCaching,
      interceptors: [
        if (kDebugMode) LoggingInterceptor(),
        ...?additionalInterceptors,
      ],
    );
  }
}

/// A service class that wraps the [Dio] instance and provides methods for
/// basic network requests.
class DioServiceProvider implements RemoteDataProvider<BaseDto> {
  DioServiceProvider({
    required Dio dioClient,
    this.globalCacheOptions,
    Iterable<Interceptor>? interceptors,
  }) : _dio = dioClient,
       _cancelToken = CancelToken() {
    if (interceptors != null) _dio.interceptors.addAll(interceptors);
  }

  /// An instance of [Dio] for executing network requests.
  final Dio _dio;

  /// A set of cache options to be used for each request
  final CacheOptions? globalCacheOptions;

  /// An instance of [CancelToken] used to pre-maturely cancel
  /// network requests.
  final CancelToken _cancelToken;

  /// This method invokes the [cancel()] method on either the input
  /// [cancelToken] or internal [_cancelToken] to pre-maturely end all
  /// requests attached to this token.
  void cancelRequests({CancelToken? cancelToken}) {
    if (cancelToken == null) {
      _cancelToken.cancel('Cancelled');
    } else {
      cancelToken.cancel();
    }
  }

  /// This method sends a `GET` request to the [endpoint], **decodes**
  /// the response and returns a parsed [BaseDto] with a body of type `R`.
  ///
  /// Any errors encountered during the request are caught and a custom
  /// [CustomException] is thrown.
  ///
  /// [queryParams] holds any query parameters for the request.
  ///
  /// [cancelToken] is used to cancel the request pre-maturely. If null,
  /// the **default** [cancelToken] inside [DioServiceProvider] is used.
  ///
  /// [cacheOptions] are special cache instructions that can merge and override
  /// the [globalCacheOptions].
  ///
  /// [options] are special instructions that can be merged with the request.
  @override
  Future<BaseDto> get({
    required String endpoint,
    JSON? queryParams,
    JSON? headers,
    Options? options,
    CacheOptions? cacheOptions,
    CancelToken? cancelToken,
  }) async {
    final response = await _dio.get<JSON>(
      endpoint,
      queryParameters: queryParams,
      options: _mergeDioAndCacheOptions(
        dioOptions: _mergeHeaders(options, headers),
        cacheOptions: cacheOptions,
      ),
      cancelToken: cancelToken ?? _cancelToken,
    );
    return baseDtoFromJson(response.data ?? {});
  }

  /// This method sends a `POST` request to the [endpoint], **decodes**
  /// the response and returns a parsed [BaseDto] with a body of type `R`.
  ///
  /// Any errors encountered during the request are caught and a custom
  /// [CustomException] is thrown.
  ///
  /// The [data] contains body for the request.
  ///
  /// [cancelToken] is used to cancel the request pre-maturely. If null,
  /// the **default** [cancelToken] inside [DioServiceProvider] is used.
  ///
  /// [options] are special instructions that can be merged with the request.
  @override
  Future<BaseDto> post({
    required String endpoint,
    JSON? data,
    JSON? headers,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    final response = await _dio.post<JSON>(
      endpoint,
      data: data,
      options: _mergeHeaders(options, headers),
      cancelToken: cancelToken ?? _cancelToken,
    );
    return baseDtoFromJson(response.data ?? {});
  }

  /// This method sends a `POST` request to the [endpoint], **decodes**
  /// the response and returns a parsed [BaseDto] with a body of type `R`.
  ///
  /// Any errors encountered during the request are caught and a custom
  /// [CustomException] is thrown.
  ///
  /// The [data] contains body for the request.
  ///
  /// [cancelToken] is used to cancel the request pre-maturely. If null,
  /// the **default** [cancelToken] inside [DioServiceProvider] is used.
  ///
  /// [options] are special instructions that can be merged with the request.
  Future<BaseDto> postMultipart({
    required String endpoint,
    required FormData data,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    final response = await _dio.post<JSON>(
      endpoint,
      data: data,
      options: options,
      cancelToken: cancelToken ?? _cancelToken,
    );
    return baseDtoFromJson(response.data ?? {});
  }

  /// This method sends a `PATCH` request to the [endpoint], **decodes**
  /// the response and returns a parsed [BaseDto] with a body of type `R`.
  ///
  /// Any errors encountered during the request are caught and a custom
  /// [CustomException] is thrown.
  ///
  /// The [data] contains body for the request.
  ///
  /// [cancelToken] is used to cancel the request pre-maturely. If null,
  /// the **default** [cancelToken] inside [DioServiceProvider] is used.
  ///
  /// [options] are special instructions that can be merged with the request.
  @override
  Future<BaseDto> patch({
    required String endpoint,
    JSON? data,
    JSON? queryParams,
    JSON? headers,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    final response = await _dio.patch<JSON>(
      endpoint,
      data: data,
      queryParameters: queryParams,
      options: _mergeHeaders(options, headers),
      cancelToken: cancelToken ?? _cancelToken,
    );
    return baseDtoFromJson(response.data ?? {});
  }

  /// This method sends a `PUT` request to the [endpoint], **decodes**
  /// the response and returns a parsed [BaseDto] with a body of type `R`.
  ///
  /// Any errors encountered during the request are caught and a custom
  /// [CustomException] is thrown.
  ///
  /// The [data] contains body for the request.
  ///
  /// [cancelToken] is used to cancel the request pre-maturely. If null,
  /// the **default** [cancelToken] inside [DioServiceProvider] is used.
  ///
  /// [options] are special instructions that can be merged with the request.
  @override
  Future<BaseDto> put({
    required String endpoint,
    JSON? data,
    JSON? headers,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    final response = await _dio.put<JSON>(
      endpoint,
      data: data,
      options: _mergeHeaders(options, headers),
      cancelToken: cancelToken ?? _cancelToken,
    );
    return baseDtoFromJson(response.data ?? {});
  }

  /// This method sends a `DELETE` request to the [endpoint], **decodes**
  /// the response and returns a parsed [BaseDto] with a body of type `R`.
  ///
  /// Any errors encountered during the request are caught and a custom
  /// [CustomException] is thrown.
  ///
  /// The [data] contains body for the request.
  ///
  /// [cancelToken] is used to cancel the request pre-maturely. If null,
  /// the **default** [cancelToken] inside [DioServiceProvider] is used.
  ///
  /// [options] are special instructions that can be merged with the request.
  @override
  Future<BaseDto> delete({
    required String endpoint,
    JSON? data,
    JSON? headers,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    final response = await _dio.delete<JSON>(
      endpoint,
      data: data,
      options: _mergeHeaders(options, headers),
      cancelToken: cancelToken ?? _cancelToken,
    );
    return baseDtoFromJson(response.data ?? {});
  }

  /// This method sends a `HEAD` request to the [endpoint], **decodes**
  /// the response and returns a parsed [BaseDto].
  ///
  /// HEAD requests are identical to GET requests, but without the response body.
  /// Useful for checking resource existence or metadata.
  ///
  /// [queryParams] holds any query parameters for the request.
  ///
  /// [cancelToken] is used to cancel the request pre-maturely. If null,
  /// the **default** [cancelToken] inside [DioServiceProvider] is used.
  ///
  /// [options] are special instructions that can be merged with the request.
  Future<BaseDto> head({
    required String endpoint,
    JSON? queryParams,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    final response = await _dio.head<JSON>(
      endpoint,
      queryParameters: queryParams,
      options: options,
      cancelToken: cancelToken ?? _cancelToken,
    );
    return baseDtoFromJson(response.data ?? {});
  }

  /// This method sends an `OPTIONS` request to the [endpoint], **decodes**
  /// the response and returns a parsed [BaseDto].
  ///
  /// OPTIONS requests are used to describe communication options for
  /// the target resource. Commonly used for CORS preflight requests.
  ///
  /// [queryParams] holds any query parameters for the request.
  ///
  /// [cancelToken] is used to cancel the request pre-maturely. If null,
  /// the **default** [cancelToken] inside [DioServiceProvider] is used.
  ///
  /// [options] are special instructions that can be merged with the request.
  Future<BaseDto> options({
    required String endpoint,
    JSON? queryParams,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    final response = await _dio.request<JSON>(
      endpoint,
      queryParameters: queryParams,
      options: (options ?? Options()).copyWith(method: 'OPTIONS'),
      cancelToken: cancelToken ?? _cancelToken,
    );
    return baseDtoFromJson(response.data ?? {});
  }

  /// A utility method used to merge together [Options]
  /// and [CacheOptions].
  ///
  /// Returns an [Options] object with [CacheOptions] stored
  /// in the `options.extra` key.
  Options? _mergeDioAndCacheOptions({
    Options? dioOptions,
    CacheOptions? cacheOptions,
  }) {
    if (dioOptions == null && cacheOptions == null) {
      return null;
    } else if (dioOptions == null && cacheOptions != null) {
      return cacheOptions.toOptions();
    } else if (dioOptions != null && cacheOptions == null) {
      return dioOptions;
    }

    final cacheOptionsMap = cacheOptions!.toExtra();
    final options = dioOptions!.copyWith(
      extra: <String, dynamic>{...dioOptions.extra!, ...cacheOptionsMap},
    );
    return options;
  }

  /// A utility method to merge [headers] into [Options].
  ///
  /// If [options] is null, creates a new [Options] with [headers].
  /// Otherwise, merges [headers] into existing [options].
  Options? _mergeHeaders(Options? options, JSON? headers) {
    if (headers == null && options == null) return null;
    if (headers == null) return options;
    if (options == null) return Options(headers: headers);

    return options.copyWith(
      headers: <String, dynamic>{
        ...?options.headers,
        ...headers,
      },
    );
  }
}
