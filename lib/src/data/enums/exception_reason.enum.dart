/// Enum representing different types of API exceptions.
enum ApiExceptionReason {
  unknownApiException(statusCode: 0, message: 'An unknown error occurred. Please try again.'),
  socketException(statusCode: -1, message: 'Please check your internet connection and try again.'),
  canceled(statusCode: -2, message: 'Request was cancelled.'),
  timeout(statusCode: -3, message: 'Connection timed out. Please try again.'),
  serializationException(statusCode: -4, message: 'Failed to process server response.'),
  badRequest(statusCode: 400, message: 'Invalid request. Please check your input.'),
  unauthorized(statusCode: 401, message: 'Session expired. Please log in again.'),
  forbidden(statusCode: 403, message: 'You do not have permission to perform this action.'),
  notFound(statusCode: 404, message: 'The requested resource was not found.'),
  conflict(statusCode: 409, message: 'A conflict occurred. Please try again.'),
  unprocessableEntity(statusCode: 422, message: 'Unable to process request. Please check your input.'),
  tooManyRequests(statusCode: 429, message: 'Too many requests. Please wait and try again.'),
  internalServerError(statusCode: 500, message: 'Server error. Please try again later.'),
  badGateway(statusCode: 502, message: 'Server temporarily unavailable. Please try again.'),
  serviceUnavailable(statusCode: 503, message: 'Service temporarily unavailable. Please try again later.')
  ;

  const ApiExceptionReason({required this.statusCode, required this.message});

  final int statusCode;
  final String message;
}

extension ApiExceptionReasonExtension on ApiExceptionReason {
  bool get isNetworkRelated =>
      this == ApiExceptionReason.socketException ||
      this == ApiExceptionReason.timeout ||
      this == ApiExceptionReason.badGateway ||
      this == ApiExceptionReason.serviceUnavailable;

  bool get isAlreadyHandled => isNetworkRelated;

  bool get isAuthRelated => this == ApiExceptionReason.unauthorized || this == ApiExceptionReason.forbidden;

  bool get isUnknown => this == ApiExceptionReason.unknownApiException;
}
