import 'dart:io' show SocketException;

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart' show debugPrint;
import 'package:rovvo/src/data/enums/exception_reason.enum.dart';

/// A class that intercepts network requests for logging purposes only. This is
/// the fourth interceptor in case of both request and response.
///
/// ** This interceptor doesn't modify the request or response in any way. And
/// only works in `debug` mode **
class LoggingInterceptor extends Interceptor {
  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) {
    final httpMethod = options.method.toUpperCase();
    final url = options.baseUrl + options.path;

    debugPrint('--> $httpMethod $url'); //GET www.example.com/mock_path/all

    debugPrint('\tHeaders:');
    options.headers.forEach((k, Object? v) => debugPrint('\t\t$k: $v'));

    if (options.queryParameters.isNotEmpty) {
      debugPrint('\tqueryParams:');
      options.queryParameters.forEach((k, Object? v) => debugPrint('\t\t$k: $v'));
    }

    if (options.data != null) {
      debugPrint('\tBody: ${options.data}');
    }

    debugPrint('--> END $httpMethod');

    return super.onRequest(options, handler);
  }

  @override
  void onResponse(
    Response<dynamic> response,
    ResponseInterceptorHandler handler,
  ) {
    final httpMethod = response.requestOptions.method.toUpperCase();
    final url = response.requestOptions.baseUrl + response.requestOptions.path;

    debugPrint('<-- RESPONSE');

    debugPrint('\tStatus code: ${response.statusCode}');

    debugPrint('<-- $httpMethod $url'); //GET www.example.com/mock_path/all

    if (response.statusCode == 304) {
      debugPrint('\tSource: Cache');
    } else {
      debugPrint('\tSource: Network');
    }

    debugPrint('\tResponse: ${response.data}');

    debugPrint('<-- END HTTP');

    return super.onResponse(response, handler);
  }

  @override
  void onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) {
    debugPrint('<-- ERROR');
    final httpMethod = err.requestOptions.method.toUpperCase();
    final url = err.requestOptions.baseUrl + err.requestOptions.path;

    debugPrint('\tMETHOD: $httpMethod'); // GET
    debugPrint('\tURL: $url'); // URL

    if (err.response != null) {
      final reason = _getReasonFromStatusCode(err.response?.statusCode);
      debugPrint(reason.name);
      debugPrint('\tStatus code: ${err.response?.statusCode}');

      debugPrint('${err.response!.data}');
    } else if (err.error is SocketException) {
      const reason = ApiExceptionReason.socketException;
      debugPrint('\tException: ${reason.name}');
      debugPrint('\tMessage: ${reason.message}');
    } else {
      debugPrint('\tStatus code: ${err.response?.statusCode}');
      debugPrint('Response: ${err.response}');
      debugPrint('Error: $err');
      debugPrint('\tUnknown Error');
    }

    debugPrint('<-- END ERROR');

    return super.onError(err, handler);
  }

  ApiExceptionReason _getReasonFromStatusCode(int? code) {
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
