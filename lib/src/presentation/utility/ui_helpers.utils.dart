import 'dart:developer' show log;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show Clipboard, ClipboardData, HapticFeedback, SystemChannels;
import 'package:rovvo/src/data/enums/enums.dart';
import 'package:rovvo/src/presentation/resources/res.dart';
import 'package:rovvo/src/presentation/utility/flushbar/show_flushbar.helper.dart';
import 'package:url_launcher/url_launcher.dart' show LaunchMode, canLaunchUrl, launchUrl;

final passwordValidator = RegExp(
  passwordRegEx,
);

///To remove focus from elements like buttons, input elements in general e.g
///textfields and also close keyboards
void removePrimaryFocusFromUiElement(BuildContext context) {
  final currentFocus = FocusScope.of(context);
  if (!currentFocus.hasPrimaryFocus) {
    currentFocus.unfocus();
  }

  hideOSKeyboard();
}

Future<void> hideOSKeyboard() async {
  await SystemChannels.textInput.invokeMethod('TextInput.hide');
}

Future<void> openUrl(
  String url, {
  LaunchMode mode = LaunchMode.inAppBrowserView,
}) async {
  if (url.isEmpty) {
    return;
  }

  try {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: mode);
    } else {
      log('doesnt work');
    }
  } catch (e, s) {
    log(e.toString(), stackTrace: s);
  }
}

bool isWidgetFullyVisible(GlobalKey key) {
  final context = key.currentContext;
  if (context == null) return false;

  final renderBox = context.findRenderObject() as RenderBox?;
  if (renderBox == null) return false;

  final scrollable = Scrollable.of(context);

  final viewport = scrollable.context.findRenderObject()! as RenderBox;
  final axis = scrollable.axisDirection;

  // Position of widget inside the viewport
  final offset = renderBox.localToGlobal(Offset.zero, ancestor: viewport);
  final rect = offset & renderBox.size;

  // Vertical scrolling
  if (axis == AxisDirection.down || axis == AxisDirection.up) {
    final viewportHeight = viewport.size.height;
    final topVisible = rect.top >= 0;
    final bottomVisible = rect.bottom <= viewportHeight;
    return topVisible && bottomVisible;
  }

  // Horizontal scrolling
  final viewportWidth = viewport.size.width;
  final leftVisible = (rect.left) >= 0;
  final rightVisible = (rect.right) <= viewportWidth;

  return leftVisible && rightVisible;
}

void copyToClipboard({
  required String text,
  String? copiedConfirmationText,
  bool showCopiedToast = true,
  bool toastIsPositionAtBottom = true,
  bool useHaptic = false,
}) {
  Clipboard.setData(
    ClipboardData(
      text: text,
    ),
  );

  if (useHaptic) {
    HapticFeedback.lightImpact();
  }

  if (showCopiedToast) {
    showToast(
      copiedConfirmationText ?? 'Copied',
      positionAtBottom: toastIsPositionAtBottom,
      alertType: AlertType.info,
    );
  }
}
