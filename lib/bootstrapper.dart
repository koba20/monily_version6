import 'dart:io' show Platform;

import 'package:flutter/foundation.dart' show debugPrintSynchronously, kDebugMode;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_displaymode/flutter_displaymode.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rive/rive.dart' as rive;
import 'package:rovvo/src/domain/utilities/services_injector.util.dart';

/// A wrapper class that contains methods to bootstrap the app launch.
///
/// It initializes the important services at app startup to allow
/// synchronous access to them later on.
class AppBootstrapper {
  AppBootstrapper._();

  /// Initializer for important and asyncronous app services
  /// Should be called in main after `WidgetsBinding.FlutterInitialized()`.
  ///
  /// [mainAppWidget] is the first widget that loads on app startup.
  /// [runApp] is the main app binding method that launches our [mainAppWidget].
  static Future<void> init({
    required void Function(Widget) runApp,
    required Widget mainAppWidget,
  }) async {
    await SystemChrome.setEnabledSystemUIMode(
      SystemUiMode.edgeToEdge,
      overlays: [
        SystemUiOverlay.top,
      ],
    );

    // Set preferred orientations
    await SystemChrome.setPreferredOrientations(
      [
        DeviceOrientation.portraitUp,
        DeviceOrientation.portraitDown,
      ],
    );

    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarBrightness: Brightness.dark,
        statusBarIconBrightness: Brightness.light,
      ),
    );

    // For prettyifying console debug messages
    debugPrint = _prettifyDebugPrint;

    // Initialize Rive animation engine
    await rive.RiveNative.init();

    // Set preferred refresh rate to the max possible on android (the OS may ignore this)
    if (Platform.isAndroid) {
      await FlutterDisplayMode.setHighRefreshRate();
    }

    // Register services
    await ServicesInjector.initializeServices();

    //initialize screen util and ensure sizing
    await ScreenUtil.ensureScreenSize();

    // Run the app
    runApp(mainAppWidget);
  }

  static void _prettifyDebugPrint(String? message, {int? wrapWidth}) {
    if (!kDebugMode) {
      //disable printing on release builds
      return;
    }

    final date = DateTime.now().toLocal();
    var msg = '${date.year}/${date.month}/${date.day}';
    msg += ' ${date.hour}:${date.minute}:${date.second}';
    msg += ' $message';
    debugPrintSynchronously(msg, wrapWidth: wrapWidth);
  }
}
