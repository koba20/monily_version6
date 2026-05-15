import 'dart:developer' show log;

import 'package:dio/dio.dart';
import 'package:easy_debounce/easy_throttle.dart';
import 'package:rovvo/src/data/enums/enums.dart';
import 'package:rovvo/src/domain/utilities/typedefs.dart' show JSON;
import 'package:rovvo/src/presentation/utility/flushbar/show_flushbar.helper.dart';

/// A class that holds intercepting logic for API related requests. This is
/// the second interceptor in case of both request and response.
///
/// Since this interceptor isn't responsible for error handling, if an exception
/// occurs it is passed on the next [Interceptor] or to [Dio].

class ApiInterceptor extends Interceptor {
  static const Duration _throttleDuration = Duration(seconds: 2);

  @override
  void onResponse(
    Response<dynamic> response,
    ResponseInterceptorHandler handler,
  ) {
    //Check if call was successful
    final success = ((response.data as JSON?)?['success'] as bool? ?? false) || response.statusCode == 304;

    //if successful, forward response to Dio
    if (success) {
      return handler.next(response);
    }

    //Error occured, reject response
    return handler.reject(
      DioException(
        requestOptions: response.requestOptions,
        response: response,
        type: DioExceptionType.badResponse,
      ),
      true,
    );
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    if (err.response != null && err.response!.data != null && err.response!.data is JSON) {
      final code = (err.response!.data as JSON)['statusCode'] as int? ?? err.response!.statusCode ?? 500;

      final errorReason = _getReasonFromStatusCode(code);

      if (errorReason.isNetworkRelated) {
        _handleNetworkError();
      } else if (errorReason.isAuthRelated) {
        _handleAuthError(errorReason);
      }
    } else if (err.type != DioExceptionType.cancel) {
      _handleNetworkError();
    }

    return handler.reject(err);
  }

  void _handleNetworkError() {
    log('handling global network error');
    EasyThrottle.throttle(
      'global_network_error_flushbar',
      _throttleDuration,
      () {
        showFlushBar(
          message: ApiExceptionReason.socketException.message,
        );
      },
    );
  }

  void _handleAuthError(ApiExceptionReason reason) {
    log('handling auth error: $reason');
    EasyThrottle.throttle(
      'global_auth_error_flushbar',
      _throttleDuration,
      () {
        showFlushBar(
          message: reason.message,
        );
      },
    );
  }

  ApiExceptionReason _getReasonFromStatusCode(int code) {
    return switch (code) {
      400 => ApiExceptionReason.badRequest,
      401 => ApiExceptionReason.unauthorized,
      403 => ApiExceptionReason.forbidden,
      404 => ApiExceptionReason.notFound,
      409 => ApiExceptionReason.conflict,
      422 => ApiExceptionReason.unprocessableEntity,
      429 => ApiExceptionReason.tooManyRequests,
      500 => ApiExceptionReason.internalServerError,
      502 => ApiExceptionReason.badGateway,
      503 => ApiExceptionReason.serviceUnavailable,
      _ => ApiExceptionReason.unknownApiException,
    };
  }
}
