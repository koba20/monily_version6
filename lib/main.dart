import 'package:flutter/material.dart';
import 'package:rovvo/bootstrapper.dart';
import 'package:rovvo/rovvo_app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // // Initialize easy_localization
  // await EasyLocalization.ensureInitialized();

  // Initialize app and run
  await AppBootstrapper.init(
    runApp: runApp,
    mainAppWidget: const RovvoApp(),
  );
}
