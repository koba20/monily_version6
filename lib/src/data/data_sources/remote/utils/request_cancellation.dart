import 'dart:async' show Completer;

import 'package:rovvo/src/data/data_sources/remote/exceptions/custom_exception.dart';
import 'package:rovvo/src/data/enums/exception_reason.enum.dart';

//Cancellation token to cancel future in dart
class CancellationToken {
  /// list to store complter future
  final List<Completer<dynamic>> _completers = <Completer<dynamic>>[];

  ///cancel error
  CustomException? _cancelError;

  /// whether has canceled
  bool get isCanceled {
    return _cancelError != null;
  }

  /// if request have been canceled, save the cancel Error.
  CustomException? get cancelError => _cancelError;

  /// cancel operation
  void cancel([String? msg]) {
    _cancelError = CustomException(
      message: 'Cancelled the previous request',
      exceptionType: ApiExceptionReason.canceled,
    );
    if (_completers.isNotEmpty) {
      for (final e in _completers) {
        e.completeError(cancelError!);
      }
    }
  }

  /// add a [completer] to this token
  void _addCompleter(Completer<dynamic> completer) {
    if (isCanceled) {
      completer.completeError(_cancelError!);
      _completers.remove(completer);
    } else {
      if (!_completers.contains(completer)) {
        _completers.add(completer);
      }
    }
  }

  /// remove a [completer] from this token
  void _removeCompleter(Completer<dynamic> completer) {
    _completers.remove(completer);
  }

  /// check whether it has canceled, yes ,throw
  void throwIfCancellationRequested() {
    if (isCanceled) {
      throw CustomException(exceptionType: ApiExceptionReason.canceled);
    }
  }
}

class CancellationTokenSource {
  CancellationTokenSource._();
  static Future<T> register<T>(CancellationToken? cancelToken, Future<T> future) {
    if (cancelToken != null && !cancelToken.isCanceled) {
      final completer = Completer<T>();
      cancelToken._addCompleter(completer);
      return Future.any(<Future<T>>[completer.future, future])
          .then<T>((T result) async {
            cancelToken._removeCompleter(completer);
            return result;
          })
          .catchError((Object error) {
            cancelToken._removeCompleter(completer);
            throw Exception(error.toString());
          });
    } else {
      return future;
    }
  }
}
