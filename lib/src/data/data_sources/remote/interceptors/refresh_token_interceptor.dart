import 'dart:async' show Completer, unawaited;
import 'dart:developer' show log;
import 'dart:io' show SocketException;

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:rovvo/src/data/data_sources/local/key_value_storage_service.dart';
import 'package:rovvo/src/data/data_sources/remote/exceptions/custom_exception.dart';
import 'package:rovvo/src/data/data_sources/remote/utils/jwt_validator.dart';
import 'package:rovvo/src/data/enums/exception_reason.enum.dart';
import 'package:rovvo/src/domain/utilities/env_variables.util.dart';

/// A class that holds intercepting logic for refreshing expired tokens. This
/// is the first interceptor in the queue.
///
/// Primary purpose is to handle token and header injection.
///
/// This interceptor does NOT handle authentication errors or logout logic.
/// Those should be handled by a separate error interceptor or at the
/// repository/use case layer.
class RefreshTokenInterceptor extends QueuedInterceptorsWrapper {
  // Changed to Completer<String> to return the actual bearer token
  Completer<String>? _refreshTokenCompleter;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    try {
      final headers = await _buildHeaders(options);
      options.headers.addAll(headers);
      options.extra.remove('requiresAccessToken');
      return handler.next(options);
    } on DioException catch (e) {
      return handler.reject(e, true);
    } catch (e, s) {
      log('Unexpected error in RefreshTokenInterceptor: $e', stackTrace: s);
      return handler.reject(
        _createNetworkErrorException(options, e.toString()),
        true,
      );
    }
  }

  Future<Map<String, String>> _buildHeaders(RequestOptions options) async {
    final requiresAccessToken = options.extra['requiresAccessToken'] as bool? ?? true;
    final deviceToken = keyValueStorageService.getFCMToken() ?? '';
    final appLanguage = keyValueStorageService.getLanguage();
    final deviceId = keyValueStorageService.getDeviceId() ?? '';

    final baseHeaders = <String, String>{
      ...options.headers.cast<String, String>(),
      'Content-type': 'application/json',
      'Accept': 'application/json',
      'Accept-Language': appLanguage,
      'X-API-Version': AppEnvVariables.apiVersion,
      'X-Device-ID': deviceId,
      'x-fcm-token': deviceToken,
    };

    if (requiresAccessToken) {
      final bearerToken = await _getValidBearerToken(options);
      return {
        ...baseHeaders,
        'Authorization': bearerToken,
      };
    }

    return baseHeaders;
  }

  Future<String> _getValidBearerToken(RequestOptions options) async {
    final token = keyValueStorageService.getAuthToken();

    if (token != null && !tokenHasExpired(token.accessToken ?? '')) {
      return 'Bearer ${token.accessToken}';
    }

    debugPrint('Token is expired or invalid');
    debugPrint('Initiating token refresh...');

    // Check if another refresh is already in progress
    final existingCompleter = _refreshTokenCompleter;
    if (existingCompleter != null) {
      debugPrint('Token refresh already in progress, waiting...');
      try {
        // Wait for the existing refresh to complete and return its result
        return await existingCompleter.future;
      } catch (e, s) {
        log('Error while waiting for existing token refresh: $e', stackTrace: s);
        // The error is already logged and handled in _performTokenRefresh
        rethrow;
      }
    }

    // Start a new refresh
    return _performTokenRefresh(options);
  }

  Future<String> _performTokenRefresh(RequestOptions options) async {
    final completer = Completer<String>();
    _refreshTokenCompleter = completer;

    try {
      debugPrint('Performing token refresh...');
      // TODO(Nino): Implement actual token refresh via identity repository
      // For now, throw an exception to indicate session expired
      throw CustomException(
        message: 'Session expired. Please log in again.',
        exceptionType: ApiExceptionReason.unauthorized,
      );
    } on CustomException catch (e, s) {
      log('CustomException during token refresh: $e', stackTrace: s);

      // Complete the completer with error so waiting requests also fail
      completer.completeError(e, s);
      unawaited(
        completer.future.catchError((_) {
          return '';
        }),
      );

      // Convert to DioException with proper error data
      throw _createCustomExceptionDioError(options, e);
    } on DioException catch (e, s) {
      log('DioException during token refresh: $e', stackTrace: s);

      // Complete the completer with error
      completer.completeError(e, s);
      unawaited(
        completer.future.catchError((_) {
          return '';
        }),
      );

      // Convert network errors to proper exception with response
      // This ensures the error can be handled by downstream interceptors
      // Only wrap if there's no response, otherwise preserve original
      if (e.response != null) {
        rethrow;
      } else {
        throw _createNetworkErrorException(options, e.message ?? 'Network error during token refresh');
      }
    } catch (e, s) {
      log('Unexpected error during token refresh: $e', stackTrace: s);

      // Wrap unexpected errors in CustomException
      final exception = CustomException(
        message: 'Token refresh failed unexpectedly: $e',
      );

      completer.completeError(exception, s);
      unawaited(
        completer.future.catchError((_) {
          return '';
        }),
      );
      throw _createCustomExceptionDioError(options, exception);
    } finally {
      // Always clear the completer reference after operation completes
      // This prevents memory leaks and allows new refresh attempts
      if (_refreshTokenCompleter == completer) {
        _refreshTokenCompleter = null;
        debugPrint('Token refresh completer cleared');
      }
    }
  }

  DioException _createCustomExceptionDioError(
    RequestOptions options,
    CustomException e,
  ) {
    return DioException(
      requestOptions: options,
      type: DioExceptionType.badResponse,
      response: Response(
        requestOptions: options,
        statusCode: e.exceptionType.statusCode,
        data: {
          'message': e.exceptionType.isUnknown ? e.message : e.exceptionType.message,
          'meta': e.meta,
          'statusCode': e.exceptionType.statusCode,
          'success': false,
          // Include the exception type for downstream error handling
          'exceptionType': e.exceptionType.toString(),
          'exceptionReason': e.exceptionType,
        },
      ),
    );
  }

  DioException _createNetworkErrorException(
    RequestOptions options,
    String errorMessage,
  ) {
    return DioException(
      requestOptions: options,
      type: DioExceptionType.connectionError,
      error: SocketException(errorMessage),
      response: Response(
        requestOptions: options,
        statusCode: 400,
        data: {
          'message': ApiExceptionReason.socketException.message,
          'statusCode': 400,
        },
      ),
    );
  }
}
