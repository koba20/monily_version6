import 'package:flutter/material.dart';
import 'package:rovvo/src/data/dtos/dto.dart';
import 'package:rovvo/src/data/enums/enums.dart';
import 'package:rovvo/src/domain/utilities/snackbar_manager.util.dart';

void showFlushBar({
  String message = '',
  AlertType alertType = AlertType.failed,
  Duration duration = const Duration(seconds: 3),
  VoidCallback? action,
  String? actionText,
}) {
  return snackbarManager.openSnackbar(
    SnackbarContentDto(
      message: message,
      alertType: alertType,
      action: action,
      actionText: actionText,
      duration: duration,
    ),
  );
}

/// Displays a toast notification
void showToast(
  String message, {
  bool positionAtBottom = false,
  AlertType alertType = AlertType.failed,
  Duration? displayDuration,
}) {
  return snackbarManager.showToast(
    message,
    positionAtBottom: positionAtBottom,
    alertType: alertType,
    displayDuration: displayDuration,
  );
}
