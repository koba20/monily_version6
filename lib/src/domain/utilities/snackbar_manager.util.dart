import 'dart:async';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart' show EdgeInsetsExtension;
import 'package:get/get.dart';
import 'package:rovvo/src/data/dtos/dto.dart';
import 'package:rovvo/src/data/enums/enums.dart';
import 'package:rovvo/src/presentation/resources/res.dart';
import 'package:rovvo/src/presentation/widgets.dart';

final snackbarManager = Get.find<SnackbarManager>();

class SnackbarManager extends GetxService {
  final currentSnackbar = Rx<SnackbarContentDto?>(null);
  final currentToast = Rx<String?>(null);

  static const _snackbarCooldownDuration = Duration(seconds: 2);
  static const _toastCooldownDuration = Duration(seconds: 1);

  Timer? _snackbarCooldownTimer;
  Timer? _toastCooldownTimer;
  DateTime? _lastSnackbarTime;

  void openSnackbar(SnackbarContentDto content) {
    final now = DateTime.now();

    // Check if we're in cooldown period and if the content is the same
    if (_lastSnackbarTime != null &&
        now.difference(_lastSnackbarTime!) < _snackbarCooldownDuration &&
        _isContentSimilar(currentSnackbar.value, content)) {
      log('Ignoring snackbar attempt: Too soon and similar content');
      return;
    }

    // Cancel any existing cooldown timer
    if (_snackbarCooldownTimer?.isActive ?? false) {
      log('Cancelling existing cooldown timer');
      _snackbarCooldownTimer?.cancel();
    }

    // Update the current snackbar and last shown time
    currentSnackbar.value = content;
    _lastSnackbarTime = now;

    log('Opening snackbar');

    // Show the snackbar
    Get.snackbar(
      '',
      '',
      titleText: AlertUi(
        title: content.message,
        alertType: content.alertType,
        action: content.action,
        actionText: content.actionText,
        onClose: Get.closeCurrentSnackbar,
      ),
      messageText: const SizedBox.shrink(),
      backgroundColor: Colors.transparent,
      barBlur: 0,
      borderRadius: 0,
      borderWidth: 0,
      duration: content.duration,
      margin: AppStyles.pagePadding.r + const EdgeInsets.only(top: 4).r,
      padding: EdgeInsets.zero,
      snackbarStatus: (status) {
        if (status == SnackbarStatus.CLOSED) {
          log('Snackbar closed, starting cooldown');
          _startSnackbarCooldownTimer();
        }
      },
    );
  }

  void showToast(
    String message, {
    bool positionAtBottom = true,
    AlertType alertType = AlertType.failed,
    Duration? displayDuration,
  }) {
    // Check if we're in cooldown period and if the content is the same
    if (currentToast.value == message) {
      log('Ignoring toast attempt: Too soon and similar content');
      return;
    }

    // Cancel any existing cooldown timer
    if (_toastCooldownTimer?.isActive ?? false) {
      log('Cancelling existing cooldown timer');
      _toastCooldownTimer?.cancel();
    }

    // Update the current toast
    currentToast.value = message;

    Get.snackbar(
      '',
      '',
      titleText: Align(
        child: ToastAlertUi(
          text: message,
          alertType: alertType,
        ),
      ),
      snackPosition: positionAtBottom ? SnackPosition.BOTTOM : SnackPosition.TOP,
      snackStyle: SnackStyle.FLOATING,
      messageText: const SizedBox.shrink(),
      backgroundColor: Colors.transparent,
      barBlur: 0,
      borderRadius: 0,
      borderWidth: 0,
      duration: displayDuration ?? const Duration(milliseconds: 1500),
      margin: const EdgeInsets.only(top: 4).r,
      padding: EdgeInsets.zero,
      snackbarStatus: (status) {
        if (status == SnackbarStatus.CLOSED) {
          _startToastCooldownTimer();
        }
      },
    );
  }

  void _startSnackbarCooldownTimer() {
    _snackbarCooldownTimer = Timer(_snackbarCooldownDuration, () {
      currentSnackbar.value = null;
      _lastSnackbarTime = null;
    });
  }

  void _startToastCooldownTimer() {
    _toastCooldownTimer = Timer(_toastCooldownDuration, () {
      currentToast.value = null;
    });
  }

  bool _isContentSimilar(SnackbarContentDto? a, SnackbarContentDto? b) {
    if (a == null || b == null) return false;
    return a.message == b.message && a.alertType == b.alertType;
  }
}
