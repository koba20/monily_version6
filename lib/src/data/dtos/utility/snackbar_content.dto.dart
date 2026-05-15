import 'package:flutter/material.dart';
import 'package:rovvo/src/data/enums/enums.dart';

@immutable
class SnackbarContentDto {
  const SnackbarContentDto({
    this.message = '',
    this.actionText,
    this.action,
    this.alertType = AlertType.failed,
    this.duration = const Duration(seconds: 3),
  });

  final VoidCallback? action;
  final String message;
  final String? actionText;
  final AlertType alertType;
  final Duration duration;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is SnackbarContentDto &&
            duration == other.duration &&
            action == other.action &&
            alertType == other.alertType &&
            message == other.message &&
            actionText == other.actionText);
  }

  @override
  int get hashCode => Object.hash(
    message,
    actionText,
    action,
    alertType,
    duration,
  );
}
