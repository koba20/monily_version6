//
// ignore_for_file: prefer_constructors_over_static_methods

import 'dart:developer' show log;
import 'dart:io' show SocketException;

import 'package:dio/dio.dart' show DioException, DioExceptionType;
import 'package:rovvo/src/data/enums/exception_reason.enum.dart';
import 'package:rovvo/src/domain/utilities/typedefs.dart';

/// Custom exception for API errors.
class CustomException implements Exception {
  CustomException({
    int? statusCode,
    String? message,
    this.meta,
    this.exceptionType = ApiExceptionReason.unknownApiException,
  }) : statusCode = statusCode ?? exceptionType.statusCode,
       message = message ?? exceptionType.message;

  factory CustomException.fromParsingException(Exception error, StackTrace stack) {
    log('Parsing error: $error', stackTrace: stack);
    return CustomException(
      exceptionType: ApiExceptionReason.serializationException,
      message: ApiExceptionReason.serializationException.message,
    );
  }

  factory CustomException.fromDioException(Exception error) {
    if (error is DioException) {
      return _handleDioException(error);
    }

    if (error is SocketException) {
      return CustomException(
        exceptionType: ApiExceptionReason.socketException,
        message: ApiExceptionReason.socketException.message,
      );
    }

    return CustomException(message: error.toString());
  }

  static CustomException _handleDioException(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionError:
        return CustomException(exceptionType: ApiExceptionReason.socketException);

      case DioExceptionType.cancel:
        return CustomException(exceptionType: ApiExceptionReason.canceled);

      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return CustomException(exceptionType: ApiExceptionReason.timeout);

      case DioExceptionType.badResponse:
        return _handleBadResponse(error);

      case DioExceptionType.badCertificate:
      case DioExceptionType.unknown:
        if (error.error is SocketException) {
          return CustomException(exceptionType: ApiExceptionReason.socketException);
        }
        return CustomException(message: error.message);
    }
  }

  static CustomException _handleBadResponse(DioException error) {
    final statusCode = error.response?.statusCode ?? 0;
    final data = error.response?.data;

    String? message;
    JSON? meta;

    if (data is Map<String, dynamic>) {
      message = data['message'] as String?;
      meta = data['meta'] as JSON?;
    }

    final exceptionType = _getExceptionTypeFromStatusCode(statusCode);

    return CustomException(
      statusCode: statusCode,
      message: message ?? exceptionType.message,
      meta: meta,
      exceptionType: exceptionType,
    );
  }

  static ApiExceptionReason _getExceptionTypeFromStatusCode(int statusCode) {
    return switch (statusCode) {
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

  final int statusCode;
  final String message;
  final JSON? meta;
  final ApiExceptionReason exceptionType;

  bool get isAlreadyHandled => exceptionType.isAlreadyHandled;

  @override
  String toString() => 'CustomException(statusCode: $statusCode, message: $message, type: $exceptionType)';
}
